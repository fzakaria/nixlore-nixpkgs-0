From: "Igor Voloc" <igor.voloc@ringcentral.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/44] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Sat, 07 Nov 2026 05:36:46 +0000
Message-ID: <584289.patch.32acbc0f7be8@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289/commits/32acbc0f7be87676c27f8fe713d2c90774068b4b
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anomalyco/opencode/releases/tag/v1.18.9

Co-authored-by: Thierry Delafontaine <delafthi@pm.me>

Assisted-by: OpenCode (openai/gpt-5.6-sol)
(cherry picked from commit fc6181cbaaf8b13d2bf1a9033dbee7084496b1bc)
---
 pkgs/by-name/op/opencode-desktop/package.nix | 6 ++++--
 pkgs/by-name/op/opencode/package.nix         | 6 +++---
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index ed92f8528acb..c655c6fc2e64 100644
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
index f709a903f832..0d12b3ccd11c 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "1.18.4";
+  version = "1.18.9";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tGMO5JktINO8kXAHFQftn+JCrzwvpmNipTa8V0aIfNI=";
+    hash = "sha256-uvKzjPquhjm5OdDdoqexJQfDkN0OOXOW8RbdSka12NQ=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     # NOTE: Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash = "sha256-jMZSDlqNObSmWJZ0Xn0IwfYC2+mBbRYorfgD5Y2sHWs=";
+    outputHash = "sha256-cXA4umq5rPApiQdpFGB8jGmFB+e1+WkoFZUXKak1za0=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
