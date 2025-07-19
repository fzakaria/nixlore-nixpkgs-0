From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opendrop: migrate package definitions
Date: Sat, 19 Jul 2025 16:18:08 +0000
Message-ID: <426699.patch.4a85363afd76@nixpkgs.nixlore.dev>
In-Reply-To: <426699@nixpkgs.nixlore.dev>
References: <426699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426699/commits/4a85363afd76703c5d4098a3c66589d4f4214f10
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendrop/package.nix | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/op/opendrop/package.nix b/pkgs/by-name/op/opendrop/package.nix
index 04c93dd1827d..1a82fbbf076d 100644
--- a/pkgs/by-name/op/opendrop/package.nix
+++ b/pkgs/by-name/op/opendrop/package.nix
@@ -1,20 +1,12 @@
 {
   lib,
-  buildPythonApplication,
+  python3Packages,
   fetchFromGitHub,
-  fleep,
-  ifaddr,
-  libarchive-c,
-  pillow,
-  requests-toolbelt,
-  setuptools,
-  zeroconf,
-  pytestCheckHook,
   writableTmpDirAsHomeHook,
   openssl,
 }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "opendrop";
   version = "0.13.0";
   format = "setuptools";
@@ -22,7 +14,7 @@ buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "seemoo-lab";
     repo = "opendrop";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-4FeVQO7Z6t9mjIgesdjKx4Mi+Ro5EVGJpEFjCvB2SlA=";
   };
 
@@ -31,7 +23,7 @@ buildPythonApplication rec {
     openssl
   ];
 
-  propagatedBuildInputs = [
+  dependencies = with python3Packages; [
     fleep
     ifaddr
     libarchive-c
@@ -45,18 +37,18 @@ buildPythonApplication rec {
     "--prefix PATH : ${lib.makeBinPath nativeBuildInputs}"
   ];
 
-  checkInputs = [
+  checkInputs = with python3Packages; [
     pytestCheckHook
   ];
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
-  meta = with lib; {
+  meta = {
     description = "Open Apple AirDrop implementation written in Python";
     homepage = "https://owlink.org/";
     changelog = "https://github.com/seemoo-lab/opendrop/releases/tag/${src.rev}";
-    license = licenses.gpl3Only;
-    maintainers = [ ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "opendrop";
     platforms = [ "x86_64-linux" ];
   };
