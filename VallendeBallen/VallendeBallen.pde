Ball[] ballen = new Ball[4];

float balkjeX;
float balkjeY = 550;
float balkjeBreedte = 120;
float balkjeHoogte = 20;

int score = 0;
int levens = 5;

void setup() {
  size(600, 600);

  for (int i = 0; i < ballen.length; i++) {
    ballen[i] = new Ball();
  }
}

void draw() {
  background(255, 255, 255);

  balkjeX = mouseX - balkjeBreedte / 2;
  fill(0, 0, 255);
  rect(balkjeX, balkjeY, balkjeBreedte, balkjeHoogte);

  for (int i = 0; i < ballen.length; i++) {
    ballen[i].move();
    ballen[i].display();

    if (ballen[i].raaktBalkje()) {
      score = score + 1;
      ballen[i].reset();
    } else if (ballen[i].isUitBeeld()) {
      levens = levens - 1;
      ballen[i].reset();
    }
  }

  fill(0, 0, 0);
  text("Score: " + score, 20, 30);
  text("Levens: " + levens, 20, 50);

  if (levens <= 0) {
    background(255, 255, 255);
    text("Game over! Je score is " + score, 220, 300);
    noLoop();
  }
}

class Ball {
  float x;
  float y;
  float diameter;
  float snelheid;

  Ball() {
    x = random(width);
    y = 0;
    diameter = random(20, 60);
    snelheid = random(1, 4);
  }

  void move() {
    y = y + snelheid;
  }

  void display() {
    fill(255, 0, 0);
    ellipse(x, y, diameter, diameter);
  }

  void reset() {
    x = random(width);
    y = 0;
  }

  boolean isUitBeeld() {
    return y - diameter / 2 > height;
  }

  boolean raaktBalkje() {
    return y + diameter / 2 >= balkjeY && x >= balkjeX && x <= balkjeX + balkjeBreedte;
  }
}
