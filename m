From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonshine: 0.17.2 -> 0.18.0
Date: Wed, 18 Nov 2026 22:58:26 +0000
Message-ID: <590141.patch.3e6a78982c92@nixpkgs.nixlore.dev>
In-Reply-To: <590141@nixpkgs.nixlore.dev>
References: <590141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590141/commits/3e6a78982c92d9dfb11aba3e6759d0d578ba161d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hgaiser/moonshine/compare/v0.17.2...v0.18.0

Changelog: https://github.com/hgaiser/moonshine/releases/tag/v0.18.0
---
 pkgs/by-name/mo/moonshine/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index c50d9f0a6ed1..e4905eb22f64 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -19,6 +19,7 @@
   vulkan-loader,
   aws-lc,
   sqlite,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -91,18 +92,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moonshine";
-  version = "0.17.2";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "hgaiser";
     repo = "moonshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qxq+Xcq5It5NWwtmluUd0EiHqp5uuMndEc/UnBbWm0E=";
+    hash = "sha256-bg32tFTJCNkihOvTEOsVyUt91OgEAAmL+IpRptTasNk=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-bAgFVFBtSuoUk7hImOUCUZc05sCb4J3oUxKCFjHwYX4=";
+  cargoHash = "sha256-hLjJMtEtmCEtZxDSu9TpETtoYMZiQ6yutAaK5k1RpLQ=";
 
   cargoBuildFlags = [
     "-p"
@@ -165,6 +166,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     } "$out/bin/moonshine"
   '';
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
@@ -185,7 +188,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       can play games remotely as if you were sitting in front of it.
     '';
     homepage = "https://github.com/hgaiser/moonshine";
-    changelog = "https://github.com/hgaiser/moonshine/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/hgaiser/moonshine/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
       neobrain
