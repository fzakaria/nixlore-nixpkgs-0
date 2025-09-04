From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.napari-npe2: fix build
Date: Thu, 04 Sep 2025 22:46:23 +0000
Message-ID: <440266.patch.2fdf333799ca@nixpkgs.nixlore.dev>
In-Reply-To: <440266@nixpkgs.nixlore.dev>
References: <440266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440266/commits/2fdf333799ca8aff9691063d6c7b25dfe45e8a35
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari-npe2/default.nix    | 32 ++++++++++---------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
index 02a0a99047e3..25b6bfbbd2da 100644
--- a/pkgs/development/python-modules/napari-npe2/default.nix
+++ b/pkgs/development/python-modules/napari-npe2/default.nix
@@ -1,20 +1,20 @@
 {
   lib,
-  appdirs,
-  build,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
   hatch-vcs,
-  magicgui,
-  napari, # reverse dependency, for tests
-  pydantic,
   pythonOlder,
-  pytomlpp,
   pyyaml,
+  platformdirs,
+  build,
+  psygnal,
+  pydantic,
+  tomli-w,
+  tomli,
   rich,
   typer,
-  tomli-w,
+  napari, # reverse dependency, for tests
 }:
 
 buildPythonPackage rec {
@@ -37,15 +37,17 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    appdirs
+    pyyaml
+    platformdirs
     build
-    magicgui
+    psygnal
     pydantic
-    pytomlpp
-    pyyaml
+    tomli-w
     rich
     typer
-    tomli-w
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [
+    tomli
   ];
 
   pythonImportsCheck = [ "npe2" ];
@@ -54,11 +56,11 @@ buildPythonPackage rec {
     inherit napari;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Plugin system for napari (the image visualizer)";
     homepage = "https://github.com/napari/npe2";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ SomeoneSerge ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
     mainProgram = "npe2";
   };
 }
