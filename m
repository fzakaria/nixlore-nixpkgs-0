From: "con-f-use" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.devpi-common: 4.1.0 -> 4.1.1
Date: Thu, 26 Feb 2026 14:18:15 +0000
Message-ID: <494383.patch.e5060e2ba27c@nixpkgs.nixlore.dev>
In-Reply-To: <494383@nixpkgs.nixlore.dev>
References: <494383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494383/commits/e5060e2ba27c75a7e67e1268ecaad2bbcf6e5bc0
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/devpi-common/default.nix   | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index 81a192e43c2e..9612d04024aa 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   lazy,
   packaging-legacy,
   pytestCheckHook,
@@ -12,17 +12,20 @@
   nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "devpi-common";
-  version = "4.1.0";
+  version = "4.1.1";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "devpi-common";
-    inherit version;
-    hash = "sha256-WNf3YeP+f9/kScSmqeI1DU3fvrZssPbSCAJRQpQwMNM=";
+  src = fetchFromGitHub {
+    owner = "devpi";
+    repo = "devpi";
+    tag = "common-${finalAttrs.version}";
+    hash = "sha256-YFY2iLnORzFxnfGYU2kCpJL8CZi+lALIkL1bRpfd4NE=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/common";
+
   build-system = [
     setuptools
     setuptools-changelog-shortener
@@ -44,7 +47,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/devpi/devpi";
     description = "Utilities jointly used by devpi-server and devpi-client";
-    changelog = "https://github.com/devpi/devpi/blob/common-${version}/common/CHANGELOG";
+    changelog = "https://github.com/devpi/devpi/blob/common-${finalAttrs.version}/common/CHANGELOG";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       confus
@@ -52,4 +55,4 @@ buildPythonPackage rec {
       makefu
     ];
   };
-}
+})
