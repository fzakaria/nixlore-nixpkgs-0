From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.benqprojector: 0.1.6 -> 0.1.8
Date: Sat, 27 Sep 2025 18:54:08 +0000
Message-ID: <446737.patch.6fb40476aa1a@nixpkgs.nixlore.dev>
In-Reply-To: <446737@nixpkgs.nixlore.dev>
References: <446737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446737/commits/6fb40476aa1af7ab63ac2a29810e0f1b45a3cf80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rrooggiieerr/benqprojector.py/releases/tag/0.1.8
---
 pkgs/development/python-modules/benqprojector/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/benqprojector/default.nix b/pkgs/development/python-modules/benqprojector/default.nix
index 4dd1e9c0fea8..9097b9312db7 100644
--- a/pkgs/development/python-modules/benqprojector/default.nix
+++ b/pkgs/development/python-modules/benqprojector/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiofiles,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
@@ -10,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "benqprojector";
-  version = "0.1.6";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rrooggiieerr";
     repo = "benqprojector.py";
     tag = version;
-    hash = "sha256-Ys2C44kr5gd6tXO51OFRx4YVKVRGLfFPCYDFGt+gN0c=";
+    hash = "sha256-BttaLpjiybjeoJhOXfo6Qlox4bRqf9auvNg/wtm9gMQ=";
   };
 
   build-system = [
@@ -26,6 +27,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    aiofiles
     pyserial
     pyserial-asyncio-fast
   ];
@@ -38,7 +40,7 @@ buildPythonPackage rec {
   meta = rec {
     description = "Python library to control BenQ projectors";
     homepage = "https://github.com/rrooggiieerr/benqprojector.py";
-    changelog = "${homepage}/releases/tag/${version}";
+    changelog = "${homepage}/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sephalon ];
   };
