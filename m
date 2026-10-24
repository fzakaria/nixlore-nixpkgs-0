From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.confight: use source from GitHub
Date: Sat, 24 Oct 2026 10:06:55 +0000
Message-ID: <578250.patch.ad28790dd5c7@nixpkgs.nixlore.dev>
In-Reply-To: <578250@nixpkgs.nixlore.dev>
References: <578250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578250/commits/ad28790dd5c7c77724676e05691f32ea78eb37ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/confight/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/confight/default.nix b/pkgs/development/python-modules/confight/default.nix
index 5ea3767cf08e..02289082c845 100644
--- a/pkgs/development/python-modules/confight/default.nix
+++ b/pkgs/development/python-modules/confight/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   toml,
 }:
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   version = "2.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-iodoexnh9tG4dgkjDXCUzWRFDhRlJ3HRgaNhxG2lwPY=";
+  src = fetchFromGitHub {
+    owner = "Avature";
+    repo = "confight";
+    tag = version;
+    hash = "sha256-3tsTVCtnFk9qNv3oGg96OKoRIke0Q//pW3iZAdh1g4s=";
   };
 
   build-system = [ setuptools ];
@@ -26,7 +28,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python context manager for managing pid files";
-    homepage = "https://github.com/avature/confight";
+    homepage = "https://github.com/Avature/confight";
     changelog = "https://github.com/Avature/confight/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mkg20001 ];
