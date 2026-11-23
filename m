From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: 8.35.0 -> 8.36.0
Date: Mon, 23 Nov 2026 11:08:30 +0000
Message-ID: <592076.patch.28d847ebdb43@nixpkgs.nixlore.dev>
In-Reply-To: <592076@nixpkgs.nixlore.dev>
References: <592076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592076/commits/28d847ebdb43bee89718fe65e7023fd48877312e
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c5ff6a9fe00f5b8a3e391da15870a7077b96373)
---
 pkgs/by-name/si/signal-desktop/libsignal-node.nix |  8 ++++----
 pkgs/by-name/si/signal-desktop/package.nix        | 10 +++++-----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/libsignal-node.nix b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
index cab0e2e6af2d..af9f6fb63dc3 100644
--- a/pkgs/by-name/si/signal-desktop/libsignal-node.nix
+++ b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
@@ -15,23 +15,23 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-node";
-  version = "0.106.0";
+  version = "0.106.2";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RaUquKmEoZMR5ckRKyBThcc64mSz5tGXMN1k6svadBs=";
+    hash = "sha256-r26OLvxgLqF6v3BZOQqTMCmZUiugPMjooLJZ3x9cNdE=";
   };
 
-  cargoHash = "sha256-EBRphqhYtc/KK/kS1enN7xREZqC+Ou5xN2BsY9X7nj4=";
+  cargoHash = "sha256-h8ltw6YaoRA5LN/s2m3/AD9bYUCQy4Nf8kOpEfGlH+U=";
 
   npmRoot = "node";
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-npm-deps";
     inherit (finalAttrs) version src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-    hash = "sha256-vCFjkWflQVn70SvXWod4clkl8woYNuHA9ZCJ86TDEtg=";
+    hash = "sha256-s/N6bPvabtBc8NNKHdK4fzv2bXtBMTXUUISYAjiA0Uk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index f3cbd16e4605..69b6b4d3991f 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -47,13 +47,13 @@ let
   webrtc = callPackage ./webrtc.nix { ringrtcSrc = ringrtc.src; };
   ringrtc = callPackage ./ringrtc.nix { inherit webrtc; };
 
-  version = "8.35.0";
+  version = "8.36.0";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "Signal-Desktop";
     tag = "v${version}";
-    hash = "sha256-REvgZ3xp/29kokMB/ThR3ZdPjqJfRC8PH7dJ5F+mrPQ=";
+    hash = "sha256-DH5VuHCSlDfS+tnjx5nWmm6FAttEhli2Yf+ODk+XYTE=";
     # Emoji font files will be added in `postFetch` if `withAppleEmojis` is enabled. They
     # are fetched separately below.
     postFetch = ''
@@ -89,7 +89,7 @@ let
         pnpm config set fetch-timeout 300000
       '';
       fetcherVersion = 5;
-      hash = "sha256-QTtGgkRFQMiOs+g/enYq5Kt3sytiUiAHnFy/vibA/qE=";
+      hash = "sha256-NjEgZ8dXMBS6pWmUBq2j8MaxAZreB1Fs8CYs1p3zAls=";
     };
 
     nativeBuildInputs = [
@@ -197,7 +197,7 @@ stdenv.mkDerivation (finalAttrs: {
       pnpm config set fetch-timeout 300000
     '';
     fetcherVersion = 5;
-    hash = "sha256-QTtGgkRFQMiOs+g/enYq5Kt3sytiUiAHnFy/vibA/qE=";
+    hash = "sha256-NjEgZ8dXMBS6pWmUBq2j8MaxAZreB1Fs8CYs1p3zAls=";
   };
 
   env = {
@@ -205,7 +205,7 @@ stdenv.mkDerivation (finalAttrs: {
     SIGNAL_ENV = "production";
     # Signal enforces that builds expire 90 days after the last source code change to disallow sending messages from older versions.
     # We set the source-changed date to match the corresponding upstream release date.
-    SOURCE_DATE_EPOCH = 1794438623;
+    SOURCE_DATE_EPOCH = 1795099114;
   }
   // lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-darwin") {
     # Test Node's legacy async-context implementation for the Rolldown
