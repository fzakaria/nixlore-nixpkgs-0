From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: build with python313 to fix server startup
Date: Sun, 27 Sep 2026 12:11:58 +0000
Message-ID: <567463.patch.0a7f25394ce5@nixpkgs.nixlore.dev>
In-Reply-To: <567463@nixpkgs.nixlore.dev>
References: <567463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567463/commits/0a7f25394ce537b706ef965592053102d6694b7c
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14 changed the default multiprocessing start method on Linux
from fork to forkserver. CodeChecker relies on fork, so `CodeChecker
server` crashes on startup with a PicklingError.

https://github.com/Ericsson/codechecker/issues/4773

Assisted-by: claude-code with claude opus 5.5
---
 pkgs/by-name/co/codechecker/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index 0f2fb94eab3d..f4c5a44d4d8b 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchPypi,
   makeWrapper,
-  python3Packages,
+  python313Packages,
   libclang,
   clang-tools,
   cppcheck,
@@ -14,7 +14,9 @@
   withGcc ? false,
   withInfer ? false,
 }:
-python3Packages.buildPythonApplication (finalAttrs: {
+# Starting the codechecker server currently breaks with Python 3.14
+# https://github.com/Ericsson/codechecker/issues/4773
+python313Packages.buildPythonApplication (finalAttrs: {
   pname = "codechecker";
   version = "6.28.0";
   pyproject = true;
@@ -26,11 +28,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-wxV+/hzsk7RrzWTXNz5HyweYdFFI1upNS508QRPCefo=";
   };
 
-  build-system = with python3Packages; [
+  build-system = with python313Packages; [
     setuptools
   ];
 
-  dependencies = with python3Packages; [
+  dependencies = with python313Packages; [
     alembic
     argcomplete
     authlib
@@ -51,7 +53,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = true;
-  nativeBuildInputs = with python3Packages; [
+  nativeBuildInputs = with python313Packages; [
     makeWrapper
     pythonRelaxDepsHook
   ];
