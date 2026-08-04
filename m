From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vpcs: enable strictDeps, add versionCheckHook, meta.changelog
Date: Tue, 04 Aug 2026 10:59:00 +0000
Message-ID: <549101.patch.31de722ea999@nixpkgs.nixlore.dev>
In-Reply-To: <549101@nixpkgs.nixlore.dev>
References: <549101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549101/commits/31de722ea9990a8e1cc20de7a0ffe7989dad8205
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpcs/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vp/vpcs/package.nix b/pkgs/by-name/vp/vpcs/package.nix
index 258e79efc224..7e2943a8a9ba 100644
--- a/pkgs/by-name/vp/vpcs/package.nix
+++ b/pkgs/by-name/vp/vpcs/package.nix
@@ -2,14 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  testers,
-  vpcs,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vpcs";
   version = "0.8.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = "vpcs";
@@ -34,10 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru.tests.version = testers.testVersion {
-    package = vpcs;
-    command = "vpcs -v";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
 
   meta = {
     description = "Simple virtual PC simulator";
@@ -46,7 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
       ping/traceroute them, or ping/traceroute the other hosts/routers from the
       VPCS when you study the Cisco routers in the dynamips.
     '';
-    inherit (finalAttrs.src.meta) homepage;
+    homepage = "https://github.com/GNS3/vpcs";
+    changelog = "https://github.com/GNS3/vpcs/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "vpcs";
