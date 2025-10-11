From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.kestra: fix build
Date: Sat, 11 Oct 2025 21:18:16 +0000
Message-ID: <451134.patch.d26d0eb38e43@nixpkgs.nixlore.dev>
In-Reply-To: <451134@nixpkgs.nixlore.dev>
References: <451134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451134/commits/d26d0eb38e43a309accf8f9d2513504fd10785da
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kestra/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
index c6039c8a121c..73df35cd2b36 100644
--- a/pkgs/development/python-modules/kestra/default.nix
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -4,7 +4,10 @@
   fetchFromGitHub,
   setuptools,
   requests,
+  amazon-ion,
+  python-dateutil,
   pytestCheckHook,
+  pytest-mock,
   requests-mock,
 }:
 buildPythonPackage rec {
@@ -25,14 +28,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  preBuild = ''
-    # Required for building the library (https://github.com/kestra-io/libs/blob/v0.20.0/python/setup.py#L20)
-    # The path resolve to CWD, so README.md isn't picked in the parent folder
-    ln -s ../README.md README.md
-  '';
-
   dependencies = [
     requests
+    amazon-ion
+    python-dateutil
   ];
 
   pythonImportsCheck = [
@@ -42,6 +41,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     requests-mock
+    pytest-mock
   ];
 
   meta = {
