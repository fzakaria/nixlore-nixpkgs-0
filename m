From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devpi-client: 7.2.0 -> 7.2.1
Date: Fri, 20 Mar 2026 00:18:34 +0000
Message-ID: <501471.patch.af3d33655bba@nixpkgs.nixlore.dev>
In-Reply-To: <501471@nixpkgs.nixlore.dev>
References: <501471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501471/commits/af3d33655bba70a074fe7ccbb6bccc297b970c2a
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devpi-client/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
index f28848a11253..2477609f238f 100644
--- a/pkgs/by-name/de/devpi-client/package.nix
+++ b/pkgs/by-name/de/devpi-client/package.nix
@@ -4,21 +4,24 @@
   git,
   glibcLocales,
   python3,
-  fetchPypi,
+  fetchFromGitHub,
   nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "devpi-client";
-  version = "7.2.0";
+  version = "7.2.1";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "devpi-client";
-    inherit (finalAttrs) version;
-    hash = "sha256-wUM2hFjDh4unvuah2bQY4uZZVxo4VmFPWNdriigmnXs=";
+  src = fetchFromGitHub {
+    owner = "devpi";
+    repo = "devpi";
+    tag = "client-${finalAttrs.version}";
+    hash = "sha256-rAku3oHcmzFNA/MP/64382gCTgqopwjjy4S4HTEFZiY=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/client";
+
   build-system = with python3.pkgs; [
     setuptools
     setuptools-changelog-shortener
@@ -34,6 +37,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pkginfo
     pluggy
     platformdirs
+    requests
   ];
 
   nativeCheckInputs = [
