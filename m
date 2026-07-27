From: "Igor Voloc" <igor.voloc@ringcentral.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Mon, 27 Jul 2026 21:28:51 +0000
Message-ID: <546440.patch.fc6181cbaaf8@nixpkgs.nixlore.dev>
In-Reply-To: <546440@nixpkgs.nixlore.dev>
References: <546440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546440/commits/fc6181cbaaf8b13d2bf1a9033dbee7084496b1bc
X-GitHub-Login: igorvolocRC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anomalyco/opencode/releases/tag/v1.18.9

Co-authored-by: Thierry Delafontaine <delafthi@pm.me>

Assisted-by: OpenCode (openai/gpt-5.6-sol)
---
 pkgs/by-name/op/opencode-desktop/package.nix | 6 ++++--
 pkgs/by-name/op/opencode/package.nix         | 6 +++---
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 5bc167460c31..163b423fd8f8 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -2,7 +2,7 @@
   autoPatchelfHook,
   bun,
   copyDesktopItems,
-  electron_41,
+  electron_42,
   lib,
   makeBinaryWrapper,
   makeDesktopItem,
@@ -17,7 +17,7 @@
 }:
 
 let
-  electron = electron_41;
+  electron = electron_42;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode-desktop";
@@ -47,10 +47,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # resolve on glibc systems. They aren't loaded at runtime on the host libc anyway.
   autoPatchelfIgnoreMissingDeps = [ "libc.musl-*.so.*" ];
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    NODE_OPTIONS = "--max-old-space-size=4096";
     OPENCODE_CHANNEL = "prod";
     MODELS_DEV_API_JSON = "${models-dev}/dist/_api.json";
     OPENCODE_DISABLE_MODELS_FETCH = true;
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 9639646dc059..47a147a43bff 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -16,7 +16,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "1.18.4";
+  version = "1.18.9";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tGMO5JktINO8kXAHFQftn+JCrzwvpmNipTa8V0aIfNI=";
+    hash = "sha256-uvKzjPquhjm5OdDdoqexJQfDkN0OOXOW8RbdSka12NQ=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -78,7 +78,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # NOTE: Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash = "sha256-jMZSDlqNObSmWJZ0Xn0IwfYC2+mBbRYorfgD5Y2sHWs=";
+    outputHash = "sha256-cXA4umq5rPApiQdpFGB8jGmFB+e1+WkoFZUXKak1za0=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
