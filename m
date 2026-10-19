From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agentaps: 0.5.0 -> 0.6.0
Date: Mon, 19 Oct 2026 09:37:46 +0000
Message-ID: <575919.patch.66957a8fe770@nixpkgs.nixlore.dev>
In-Reply-To: <575919@nixpkgs.nixlore.dev>
References: <575919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575919/commits/66957a8fe770931458372ee7739de2d907f9d374
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cachix/agentaps/releases/tag/v0.6.0

Add Zig 0.16 and prefetch the embedded Ghostty dependencies for offline
sandbox builds. Include libc++, libxml2, and ALSA for the terminal and
voice recording features, and follow the upstream repository transfer.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ag/agentaps/package.nix | 39 +++++++++++++++++++++++-----
 1 file changed, 33 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ag/agentaps/package.nix b/pkgs/by-name/ag/agentaps/package.nix
index 36b5b5cd728a..860ef3ab7267 100644
--- a/pkgs/by-name/ag/agentaps/package.nix
+++ b/pkgs/by-name/ag/agentaps/package.nix
@@ -7,51 +7,78 @@
   makeWrapper,
   wrapGAppsHook4,
   versionCheckHook,
+  alsa-lib,
   fontconfig,
   freetype,
   gtk4,
   libGL,
   libxcb,
   libxkbcommon,
+  libxml2,
+  llvmPackages,
   qt6,
   vulkan-loader,
   wayland,
+  zig_0_16,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agentaps";
-  version = "0.5.0";
+  version = "0.6.0";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "domenkozar";
+    owner = "cachix";
     repo = "agentaps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nPA3kRbWyWWUa8L/dVGXaHCQ9onKL0Loe5mxE+mIfQM=";
+    hash = "sha256-JBAIr21yk81+pSQnnNXv4hdZEUY9HngYGJP+5/Wqa2I=";
   };
 
-  cargoHash = "sha256-wg56HjRsGm0noQRD5hdHQkmbe56h3JHfZunuPzko66I=";
+  cargoHash = "sha256-K3c1FZWUE5bX56OcdO452qrQ4St0HXWZiWFBKWoyjX4=";
+
+  zigDeps = zig_0_16.fetchDeps {
+    inherit (finalAttrs) pname version;
+    src = "${finalAttrs.cargoDeps}/source-registry-0/gpui-libghostty-0.3.1/vendor/ghostty";
+    fetchAll = true;
+    hash = "sha256-l6BjpfE7S/q4D0BIx5p6EfdawgovZ2PtOUWH3eWEuc8=";
+  };
 
   nativeBuildInputs = [
     makeWrapper
     pkg-config
     qt6.wrapQtAppsHook
     wrapGAppsHook4
+    zig_0_16
   ];
 
   buildInputs = [
+    alsa-lib
     fontconfig
     freetype
     gtk4
     libGL
     libxcb
     libxkbcommon
+    libxml2
+    llvmPackages.libcxx
     qt6.qtbase
     vulkan-loader
     wayland
   ];
 
+  # Cargo drives the embedded Ghostty build.
+  dontUseZigBuild = true;
+  dontUseZigCheck = true;
+  dontUseZigInstall = true;
+
+  postConfigure = ''
+    export GHOSTTY_ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
+    cp -r ${finalAttrs.zigDeps} "$GHOSTTY_ZIG_GLOBAL_CACHE_DIR/p"
+    chmod -R u+w "$GHOSTTY_ZIG_GLOBAL_CACHE_DIR/p"
+    mkdir -p "$GHOSTTY_ZIG_GLOBAL_CACHE_DIR/tmp"
+  '';
+
   nativeCheckInputs = [ git ];
 
   # The login shell test requires /bin/sh and /usr/bin/env, which are absent in the sandbox.
@@ -81,8 +108,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Desktop client for Agent Client Protocol agents";
-    homepage = "https://github.com/domenkozar/agentaps";
-    changelog = "https://github.com/domenkozar/agentaps/blob/v${finalAttrs.version}/CHANGELOG.md";
+    homepage = "https://github.com/cachix/agentaps";
+    changelog = "https://github.com/cachix/agentaps/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     mainProgram = "agentaps";
     maintainers = with lib.maintainers; [ domenkozar ];
