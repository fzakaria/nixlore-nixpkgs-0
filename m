From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipenv-poetry-migrate: fix test
Date: Wed, 05 Nov 2025 19:05:44 +0000
Message-ID: <458903.patch.8f8fce52d44f@nixpkgs.nixlore.dev>
In-Reply-To: <458903@nixpkgs.nixlore.dev>
References: <458903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458903/commits/8f8fce52d44fa8298448c70f24bbd0565c6d6fa6
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pi/pipenv-poetry-migrate/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
index 05a05d9ab39a..18635abe379b 100644
--- a/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
+++ b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
@@ -18,16 +18,16 @@ python3Packages.buildPythonApplication rec {
 
   build-system = [ python3Packages.poetry-core ];
 
-  pythonRelaxDeps = [
-    "typer"
-  ];
-
   dependencies = with python3Packages; [
     setuptools # for pkg_resources
     tomlkit
     typer
   ];
 
+  # typer for Click >= 8.2 removed "mix_stderr", upstream pins to 8.1.8
+  # https://typer.tiangolo.com/release-notes/#0160
+  disabledTestPaths = [ "tests/test_cli.py" ];
+
   nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
   meta = {
