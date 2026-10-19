From: "luccahuguet" <lucca.huguet2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: add withAlsaPlugins option
Date: Mon, 19 Oct 2026 19:55:10 +0000
Message-ID: <576092.patch.59ad68093946@nixpkgs.nixlore.dev>
In-Reply-To: <576092@nixpkgs.nixlore.dev>
References: <576092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576092/commits/59ad68093946c0c978a2200d2c2f80d3bd16f7d7
X-GitHub-Login: luccahuguet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Voice mode on non-NixOS hosts whose ALSA config routes the default
device to PipeWire, PulseAudio or JACK cannot find the plugin in
alsa-lib's own directory. Opt in to set ALSA_PLUGIN_DIR to a join of
alsa-plugins and pipewire, as alsa-utils does. Off by default to avoid
~600 MiB of closure.

Fixes #575600

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/cl/claude-code/package.nix | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index a1c0ac8f9da5..ae1f4b3d07e4 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -9,6 +9,9 @@
   makeBinaryWrapper,
   autoPatchelfHook,
   alsa-lib,
+  alsa-plugins,
+  pipewire,
+  symlinkJoin,
   procps,
   ripgrep,
   bubblewrap,
@@ -17,12 +20,25 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
   manifest ? lib.importJSON ./manifest.zst.json,
+  # Voice mode on non-NixOS hosts whose ALSA config routes to PipeWire,
+  # PulseAudio, or JACK needs the matching plugins. Off by default because
+  # pipewire adds ~560 MiB to the closure. Commands run by claude inherit
+  # ALSA_PLUGIN_DIR.
+  withAlsaPlugins ? false,
 }:
 let
   stdenv = stdenvNoCC;
   baseUrl = "https://downloads.claude.ai/claude-code-releases";
   platformKey = "${stdenv.hostPlatform.node.platform}-${stdenv.hostPlatform.node.arch}";
   platformManifestEntry = manifest.platforms.${platformKey};
+  # ALSA_PLUGIN_DIR must reference a single directory.
+  alsaPluginDir = symlinkJoin {
+    name = "claude-code-alsa-plugins";
+    paths = map (pkg: "${pkg}/lib/alsa-lib") [
+      alsa-plugins
+      pipewire
+    ];
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "claude-code";
@@ -60,7 +76,11 @@ stdenv.mkDerivation (finalAttrs: {
       --set USE_BUILTIN_RIPGREP 0 \
       ${lib.optionalString stdenv.hostPlatform.isLinux ''
         --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ alsa-lib ]} \
-      ''}--prefix PATH : ${
+      ''}${
+        lib.optionalString (stdenv.hostPlatform.isLinux && withAlsaPlugins) ''
+          --set-default ALSA_PLUGIN_DIR ${alsaPluginDir} \
+        ''
+      }--prefix PATH : ${
         lib.makeBinPath (
           [
             # claude-code uses [node-tree-kill](https://github.com/pkrumins/node-tree-kill) which requires procps's pgrep(darwin) or ps(linux)
