From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyosohotwaterapi: migrate to writableTmpDirAsHomeHook
Date: Tue, 12 Aug 2025 23:10:16 +0000
Message-ID: <433231.patch.c119691a7001@nixpkgs.nixlore.dev>
In-Reply-To: <433231@nixpkgs.nixlore.dev>
References: <433231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433231/commits/c119691a7001098bf695a9e66291c1cae775f9e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyosohotwaterapi/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyosohotwaterapi/default.nix b/pkgs/development/python-modules/pyosohotwaterapi/default.nix
index 6aee8b17fbdb..87e2d5c5f12e 100644
--- a/pkgs/development/python-modules/pyosohotwaterapi/default.nix
+++ b/pkgs/development/python-modules/pyosohotwaterapi/default.nix
@@ -8,6 +8,7 @@
   setuptools,
   unasync,
   urllib3,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -25,6 +26,7 @@ buildPythonPackage rec {
   build-system = [
     setuptools
     unasync
+    writableTmpDirAsHomeHook
   ];
 
   dependencies = [
@@ -34,10 +36,6 @@ buildPythonPackage rec {
     urllib3
   ];
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # Module has no tests
   doCheck = false;
 
