From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faircamp: 1.7.0 -> 2.0.2
Date: Wed, 11 Nov 2026 08:18:30 +0000
Message-ID: <586604.patch.95d9baca31a8@nixpkgs.nixlore.dev>
In-Reply-To: <586604@nixpkgs.nixlore.dev>
References: <586604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586604/commits/95d9baca31a80fe889078ddd7632c264361b8c24
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://faircamp.org/changes/2.0.0/
---
 pkgs/by-name/fa/faircamp/package.nix  | 51 ++++++++++++++++++++-------
 pkgs/by-name/fa/faircamp/test-wav.nix |  5 +--
 2 files changed, 42 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/fa/faircamp/package.nix b/pkgs/by-name/fa/faircamp/package.nix
index 4d7d8b17eb3f..1248c471247c 100644
--- a/pkgs/by-name/fa/faircamp/package.nix
+++ b/pkgs/by-name/fa/faircamp/package.nix
@@ -2,12 +2,16 @@
   lib,
   rustPlatform,
   fetchFromCodeberg,
-  makeWrapper,
+  makeBinaryWrapper,
   pkg-config,
+  dbus,
   glib,
+  libglvnd,
   libopus,
-  vips,
+  libxkbcommon,
+  wayland,
   ffmpeg,
+  fontconfig,
   callPackage,
   testers,
   faircamp,
@@ -16,34 +20,57 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "faircamp";
-  version = "1.7.0";
+  version = "2.0.2";
 
   src = fetchFromCodeberg {
     owner = "simonrepp";
     repo = "faircamp";
     rev = finalAttrs.version;
-    hash = "sha256-r5r7vfTbMPjAqMg5f7L/YfSzlxZgrSFjO6WHO64wfIo=";
+    hash = "sha256-2GlsI9lkoCobtkTnnmM6IGU3d44Ci29hn8tFVhkhDMA=";
   };
 
-  cargoHash = "sha256-11EcYZw6Dq0Ls1fhBYLlvvHeZtiaweg6JAGBmkX+acw=";
+  cargoHash = "sha256-H1bb4ETd5TqGAGPYN2GLp4P8ykcIO+cqzD30E2pdZGA=";
 
-  buildFeatures = [ "libvips" ];
+  postPatch = ''
+    # Link against the maintained system Opus instead of the bundled copy.
+    substituteInPlace $cargoDepsCopy/*/opusic-sys-*/Cargo.toml \
+      --replace-fail 'default = ["bundled"]' 'default = []'
+  '';
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
     pkg-config
   ];
 
   buildInputs = [
+    fontconfig
+    dbus
     glib
+    libglvnd
     libopus
-    vips
+    libxkbcommon
+    wayland
     zstd
   ];
 
+  # Force linking to libEGL, which is always dlopen()ed, to
+  # libwayland-client & libxkbcommon, which is dlopen()ed based on the
+  # winit backend, and to libdbus-1, which is dlopen()ed by rfd to open file dialogs.
+  env.NIX_LDFLAGS = toString [
+    "--push-state"
+    "--no-as-needed"
+    "-lEGL"
+    "-ldbus-1"
+    "-lwayland-client"
+    "-lxkbcommon"
+    "--pop-state"
+  ];
+
   postInstall = ''
-    wrapProgram $out/bin/faircamp \
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
+    for program in "$out/bin/faircamp" "$out/bin/faircamp-cli"; do
+      wrapProgram "$program" \
+        --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
+    done
   '';
 
   passthru.tests = {
@@ -52,7 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    description = "Self-hostable, statically generated bandcamp alternative";
+    description = "Static site generator for audio producers";
     mainProgram = "faircamp";
     longDescription = ''
       Faircamp takes a directory on your disk - your Catalog - and from it
@@ -66,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       website for you automatically, otherwise you can use FTP or whichever
       means you prefer to do that manually.
     '';
-    homepage = "https://simonrepp.com/faircamp/";
+    homepage = "https://faircamp.org/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fa/faircamp/test-wav.nix b/pkgs/by-name/fa/faircamp/test-wav.nix
index 272bb1b71d20..d760b83e69e9 100644
--- a/pkgs/by-name/fa/faircamp/test-wav.nix
+++ b/pkgs/by-name/fa/faircamp/test-wav.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   faircamp,
   ffmpeg,
@@ -9,7 +10,7 @@ stdenv.mkDerivation {
   meta.timeout = 60;
   buildCommand = ''
     mkdir album
-    ${ffmpeg}/bin/ffmpeg -f lavfi -i "sine=frequency=440:duration=1" album/track.wav
-    ${faircamp}/bin/faircamp --build-dir $out
+    ${lib.getExe ffmpeg} -f lavfi -i "sine=frequency=440:duration=1" album/track.wav
+    ${lib.getExe' faircamp "faircamp-cli"} build --non-interactive --build-dir $out
   '';
 }
