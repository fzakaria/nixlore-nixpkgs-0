From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simple-parsing: 0.1.8 -> 0.1.9
Date: Wed, 29 Jul 2026 19:23:05 +0000
Message-ID: <547179.patch.624345a49ec2@nixpkgs.nixlore.dev>
In-Reply-To: <547179@nixpkgs.nixlore.dev>
References: <547179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547179/commits/624345a49ec2969d1aa6329358483d8a0ffc13a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simple-parsing/default.nix        | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simple-parsing/default.nix b/pkgs/development/python-modules/simple-parsing/default.nix
index 115473b31b5c..79057050a5cc 100644
--- a/pkgs/development/python-modules/simple-parsing/default.nix
+++ b/pkgs/development/python-modules/simple-parsing/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pythonAtLeast,
@@ -27,14 +28,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "simple-parsing";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lebrice";
     repo = "SimpleParsing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nsr+I+BoVxockRGQAjG+ushRQ4CtWgkHrg5aVorSrvw=";
+    hash = "sha256-tSQgyxJ0INGQkmqRmzVgKwBd/JXr3OTecdNSfc9Nf94=";
   };
 
   build-system = [
@@ -67,6 +69,12 @@ buildPythonPackage (finalAttrs: {
 
   pytestFlags = [ "--benchmark-disable" ];
 
+  preCheck =
+    # Prevents 'Fatal Python error: Aborted' on darwin during checkPhase
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export MPLBACKEND="Agg"
+    '';
+
   disabledTests = [
     # AssertionError
     # https://github.com/lebrice/SimpleParsing/issues/338
