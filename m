From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipenv-poetry-migrate: fix build
Date: Tue, 18 Aug 2026 22:39:09 +0000
Message-ID: <554098.patch.bd620d68ef84@nixpkgs.nixlore.dev>
In-Reply-To: <554098@nixpkgs.nixlore.dev>
References: <554098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554098/commits/bd620d68ef847a46a475eb61aba1994dcc55f97f
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipenv-poetry-migrate/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
index 5eede3ded518..1fe7e5474393 100644
--- a/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
+++ b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
@@ -18,10 +18,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = [ python3Packages.poetry-core ];
 
-  pythonRelaxDeps = [ "typer" ];
+  pythonRelaxDeps = [
+    "typer"
+    "tomlkit"
+  ];
 
   dependencies = with python3Packages; [
-    setuptools # for pkg_resources
     tomlkit
     typer
   ];
