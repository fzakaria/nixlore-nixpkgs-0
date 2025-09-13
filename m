From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipenv-poetry-migrate: replax deps
Date: Sat, 13 Sep 2025 07:58:48 +0000
Message-ID: <442568.patch.23f251e27359@nixpkgs.nixlore.dev>
In-Reply-To: <442568@nixpkgs.nixlore.dev>
References: <442568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442568/commits/23f251e273593f91e5f8da7df608c609afdd7815
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pi/pipenv-poetry-migrate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
index 1b2c14a3a957..6ee10b5753b2 100644
--- a/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
+++ b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
@@ -18,6 +18,10 @@ python3Packages.buildPythonApplication rec {
 
   build-system = [ python3Packages.poetry-core ];
 
+  pythonRelaxDeps = [
+    "typer"
+  ];
+
   dependencies = with python3Packages; [
     setuptools # for pkg_resources
     tomlkit
