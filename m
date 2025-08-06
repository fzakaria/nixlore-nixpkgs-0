From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: add all meta-test
Date: Wed, 06 Aug 2025 17:04:17 +0000
Message-ID: <431498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431498
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: add all meta-test

Goal is to allow to trigger build of all 8+ tests in a single build. In the past I've overlooked running some test and since there are multiple versions of K3s the odds of getting this wrong is high (8*4=24), this comes handy.

To tests builds:

  > nix build .#k3s.passthru.tests.all
  > nix build .#k3s_1_33.passthru.tests.all
  > nix build .#k3s_1_32.passthru.tests.all
  > nix build .#k3s_1_31.passthru.tests.all
  > nix build .#k3s_1_30.passthru.tests.all

- Can test breaking some test on purpose and seeing if it catches the breakage. (It worked for me.)

Since nixfmt is already messing with formatting of all tests. I've added an extra line to each test entry to make reading it easier.

CC @NixOS/k3s

---
GitHub: https://github.com/NixOS/nixpkgs/pull/431498
base-commit: c2ae88e026f9525daf89587f3cbee584b92b6134
