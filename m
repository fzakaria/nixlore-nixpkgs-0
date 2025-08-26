From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.plyer: Maintain abit
Date: Tue, 26 Aug 2025 14:47:49 +0000
Message-ID: <437133.patch.0d76146bb7ea@nixpkgs.nixlore.dev>
In-Reply-To: <437133@nixpkgs.nixlore.dev>
References: <437133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437133/commits/0d76146bb7ea15973bc1aca2d4e3a65096fafe32
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- format = "setuptools" -> pyproject = true, add setuptools to build-system
- --replace -> --replace-fail
- Stop deleting examples dir, has seemingly no effect on the resulting output
- Drop meta-wide "with lib"
- Use writableTmpDirAsHomeHook
- Formatting
---
 .../python-modules/plyer/default.nix          | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
index 39d482712bdb..421a16a06920 100644
--- a/pkgs/development/python-modules/plyer/default.nix
+++ b/pkgs/development/python-modules/plyer/default.nix
@@ -6,12 +6,14 @@
   fetchpatch,
   keyring,
   pytestCheckHook,
+  setuptools,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "plyer";
   version = "2.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kivy";
@@ -45,20 +47,24 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    rm -r examples
     # remove all the wifi stuff. Depends on a python wifi module that has not been updated since 2016
     find -iname "wifi*" -exec rm {} \;
     substituteInPlace plyer/__init__.py \
-      --replace "wifi = Proxy('wifi', facades.Wifi)" "" \
-      --replace "'wifi', " ""
+      --replace-fail "wifi = Proxy('wifi', facades.Wifi)" "" \
+      --replace-fail "'wifi', " ""
     substituteInPlace plyer/facades/__init__.py \
-      --replace "from plyer.facades.wifi import Wifi" ""
+      --replace-fail "from plyer.facades.wifi import Wifi" ""
   '';
 
+  build-system = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [ keyring ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   enabledTestPaths = [ "plyer/tests" ];
@@ -69,18 +75,18 @@ buildPythonPackage rec {
     # The test and the API under test do work outside the nix build.
     "test_uniqueid"
   ];
+
   preCheck = ''
-    HOME=$(mktemp -d)
     mkdir -p $HOME/.config/ $HOME/Pictures
   '';
 
   pythonImportsCheck = [ "plyer" ];
 
-  meta = with lib; {
+  meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Plyer is a platform-independent api to use features commonly found on various platforms";
     homepage = "https://github.com/kivy/plyer";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     teams = [
       lib.teams.ngi
     ];
