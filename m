From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gpu-screen-recorder: use upstream's NVENC patch on a private ffmpeg
Date: Thu, 29 Oct 2026 00:51:20 +0000
Message-ID: <580322.patch.2ed23967f26b@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322/commits/2ed23967f26b23c77a8381155fe9b8497fa506a7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream guesses the NVENC API ffmpeg needs from its version, assuming the
newest nv-codec-headers. nixpkgs builds ffmpeg against 12.1, so gsr refuses
NVENC on ffmpeg 9 with drivers below 610, even though ffmpeg would accept them.

Build ffmpeg with the patch and headers upstream uses for its static builds.
This negotiates the API at runtime, lowers the minimum driver to 470 and
enables newer NVENC features. Defining GSR_FFMPEG_STATIC turns off gsr's check.

Replace gitUpdater with update.sh, which also follows the ffmpeg and
nv-codec-headers versions in upstream's wrap files.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../gp/gpu-screen-recorder/package.nix        | 33 ++++++++++++++---
 pkgs/by-name/gp/gpu-screen-recorder/update.sh | 36 +++++++++++++++++++
 2 files changed, 65 insertions(+), 4 deletions(-)
 create mode 100755 pkgs/by-name/gp/gpu-screen-recorder/update.sh

diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 26853ea6fb64..019172488ff6 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -3,9 +3,9 @@
   stdenv,
   addDriverRunpath,
   dbus,
+  fetchFromGitHub,
   fetchgit,
-  ffmpeg,
-  gitUpdater,
+  ffmpeg_9,
   libdrm,
   libglvnd,
   libjpeg_turbo,
@@ -20,6 +20,7 @@
   meson,
   ninja,
   nixosTests,
+  nv-codec-headers-13,
   pipewire,
   pkg-config,
   versionCheckHook,
@@ -57,10 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
   ];
   buildInputs = [
+    finalAttrs.passthru.ffmpeg
     libxcomposite
     libpulseaudio
     dbus
-    ffmpeg
     pipewire
     wayland
     vulkan-headers
@@ -72,6 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
   ];
 
+  # Turns off the driver check, the patched ffmpeg negotiates the NVENC API at runtime
+  env.NIX_CFLAGS_COMPILE = "-DGSR_FFMPEG_STATIC";
+
   mesonBuildType = "release";
   mesonFlags = [
     # Install the upstream systemd unit
@@ -106,8 +110,29 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    # Upstream's NVENC patch expects the versions in subprojects/{ffmpeg,nv-codec-headers}.wrap
+    nv-codec-headers = nv-codec-headers-13.overrideAttrs (
+      final: _: {
+        version = "13.0.19.0";
+        src = fetchFromGitHub {
+          owner = "FFmpeg";
+          repo = "nv-codec-headers";
+          tag = "n${final.version}";
+          hash = "sha256-nDlRBedssEiQ7WGtswFxER531jAcAmd1YA6a+pZc5gY=";
+        };
+      }
+    );
+    ffmpeg =
+      (ffmpeg_9.override {
+        nv-codec-headers-12 = finalAttrs.passthru.nv-codec-headers;
+      }).overrideAttrs
+        (old: {
+          patches = (old.patches or [ ]) ++ [
+            "${finalAttrs.src}/subprojects/packagefiles/ffmpeg-nvenc-runtime-api-version.patch"
+          ];
+        });
     tests.nixos = nixosTests.gpu-screen-recorder;
-    updateScript = gitUpdater { };
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/update.sh b/pkgs/by-name/gp/gpu-screen-recorder/update.sh
new file mode 100755
index 000000000000..57364c1750f9
--- /dev/null
+++ b/pkgs/by-name/gp/gpu-screen-recorder/update.sh
@@ -0,0 +1,36 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts gnused nix
+
+set -euo pipefail
+
+attr=$UPDATE_NIX_ATTR_PATH
+
+latest=$(list-git-tags --url=https://repo.dec05eba.com/gpu-screen-recorder | grep -E '^[0-9]+(\.[0-9]+)*$' | sort -V | tail -1)
+update-source-version "$attr" "$latest"
+
+src=$(nix-build --no-out-link -A "$attr.src")
+file=$(nix-instantiate --eval -A "$attr.meta.position" | sed -E 's/^"(.*):[0-9]+"$/\1/')
+
+pinned=$(nix-instantiate --eval -A "$attr.ffmpeg.version" | sed -E 's/^"([0-9]+).*/\1/')
+wanted=$(sed -nE 's/^directory = ffmpeg-([0-9]+).*/\1/p' "$src/subprojects/ffmpeg.wrap")
+if [ -z "$wanted" ]; then
+  echo "$attr: could not read the ffmpeg version from upstream" >&2
+  exit 1
+fi
+if [ "$pinned" != "$wanted" ]; then
+  if ! nix-instantiate --eval -A "ffmpeg_$wanted.version" >/dev/null 2>&1; then
+    echo "$attr: upstream uses ffmpeg $wanted, but ffmpeg_$wanted is not in nixpkgs" >&2
+    exit 1
+  fi
+  sed -i "s/\bffmpeg_$pinned\b/ffmpeg_$wanted/g" "$file"
+fi
+
+pinned=$(nix-instantiate --eval -A "$attr.nv-codec-headers.version" | tr -d '"')
+wanted=$(sed -n 's/^directory = nv-codec-headers-n//p' "$src/subprojects/nv-codec-headers.wrap")
+if [ -z "$wanted" ]; then
+  echo "$attr: could not read the nv-codec-headers version from upstream" >&2
+  exit 1
+fi
+if [ "$pinned" != "$wanted" ]; then
+  update-source-version "$attr.nv-codec-headers" "$wanted" --file="$file"
+fi
