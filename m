From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.periodiq: 0.13.0 -> 0.14.0
Date: Tue, 14 Jul 2026 15:39:35 +0000
Message-ID: <541843.patch.9694d18e84d2@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/9694d18e84d289d4a1eafe96a65948eb8796fcc1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/bersace/periodiq/-/compare/v0.13.0...v0.14.0
---
 .../python-modules/periodiq/default.nix       | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/periodiq/default.nix b/pkgs/development/python-modules/periodiq/default.nix
index 701bc88bc670..b50fb2c7b1b6 100644
--- a/pkgs/development/python-modules/periodiq/default.nix
+++ b/pkgs/development/python-modules/periodiq/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
-  poetry-core,
+  uv-build,
   dramatiq,
   pendulum,
   setuptools,
@@ -13,27 +13,19 @@
 
 buildPythonPackage rec {
   pname = "periodiq";
-  version = "0.13.0";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "bersace";
     repo = "periodiq";
     tag = "v${version}";
-    hash = "sha256-Pyh/T3/HGPYyaXjyM0wkQ1V7p5ibqxE1Q62QwCIJ8To=";
+    hash = "sha256-XYQ0cR0gdiX7GePqpMDG/Ml0CK+SBcNbsNB99FZ/D3I=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'poetry>=0.12' 'poetry-core' \
-      --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'
-  '';
+  build-system = [ uv-build ];
 
-  pythonRelaxDeps = [ "dramatiq" ];
-
-  nativeBuildInputs = [ poetry-core ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     dramatiq
     pendulum
     setuptools
@@ -52,7 +44,7 @@ buildPythonPackage rec {
   meta = {
     description = "Simple Scheduler for Dramatiq Task Queue";
     mainProgram = "periodiq";
-    homepage = "https://pypi.org/project/periodiq/";
+    homepage = "https://gitlab.com/bersace/periodiq";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ traxys ];
   };
