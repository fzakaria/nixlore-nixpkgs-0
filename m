From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_remark42:_1.16.4_=E2=86=92_1.18.0?=
Date: Sun, 18 Oct 2026 09:17:10 +0000
Message-ID: <575537.patch.f5ed0e67d4fd@nixpkgs.nixlore.dev>
In-Reply-To: <575537@nixpkgs.nixlore.dev>
References: <575537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575537/commits/f5ed0e67d4fd81d3615bfa86508bbfa212f908ce
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remark42/package.nix | 41 ++++++++++++++++++----------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/re/remark42/package.nix b/pkgs/by-name/re/remark42/package.nix
index ee8b0f9f71a8..d940986793a2 100644
--- a/pkgs/by-name/re/remark42/package.nix
+++ b/pkgs/by-name/re/remark42/package.nix
@@ -2,23 +2,25 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildGoModule,
-  nodejs-slim_22,
+  buildGo127Module,
+  nodejs-slim_24,
   pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
   testers,
+  nix-update-script,
+  nixosTests,
 }:
 
 let
-  pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_22; };
-  version = "1.16.4";
+  pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_24; };
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "umputun";
     repo = "remark42";
     tag = "v${version}";
-    hash = "sha256-VCFpN/8GRziD7sKVw7jK33llo0AGqygW4ghHZxrluJc=";
+    hash = "sha256-pFLZMUZQVE+8kNLTGRQEXro3ElnXBX51eT4LAnWyN/I=";
   };
 
   remark42-web = stdenv.mkDerivation (finalAttrs: {
@@ -27,10 +29,10 @@ let
 
     strictDeps = true;
 
-    sourceRoot = "${src.name}/frontend";
+    sourceRoot = "${finalAttrs.src.name}/frontend/apps/remark42";
 
     nativeBuildInputs = [
-      nodejs-slim_22
+      nodejs-slim_24
       pnpm
       pnpmConfigHook
     ];
@@ -44,13 +46,13 @@ let
         ;
       inherit pnpm;
       fetcherVersion = 4;
-      hash = "sha256-PInNiI8hcXzQoYWtHUy6BTQKgII7rHzlbSGFc+ixz7k=";
+      hash = "sha256-OemJpM50bh/qolGOKyqKjoc5cn/re4LFa8ll4Hhihlo=";
     };
 
     buildPhase = ''
       runHook preBuild
 
-      pnpm --filter ./apps/remark42 --fail-if-no-match run build
+      pnpm run build
 
       runHook postBuild
     '';
@@ -59,13 +61,13 @@ let
       runHook preInstall
 
       mkdir -p $out/web
-      cp -r "apps/remark42/public/." $out/web/
+      cp -r "public/." $out/web/
 
       runHook postInstall
     '';
   });
 in
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "remark42";
   inherit version src;
 
@@ -94,10 +96,19 @@ buildGoModule (finalAttrs: {
     mv "$out/bin/app" "$out/bin/remark42"
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "remark42 --help";
-    version = "v${finalAttrs.version}";
+  __darwinAllowLocalNetworking = true;
+
+  passthru = {
+    inherit remark42-web;
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=remark42-web" ]; };
+    tests = {
+      inherit (nixosTests) remark42;
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "remark42 --help";
+        version = "v${finalAttrs.version}";
+      };
+    };
   };
 
   meta = {
