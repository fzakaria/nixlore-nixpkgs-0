From: "toino" <me@toino.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: add alsa-lib and libpulseaudio for attention sounds
Date: Fri, 04 Dec 2026 12:44:34 +0000
Message-ID: <597485.patch.3c672bdace78@nixpkgs.nixlore.dev>
In-Reply-To: <597485@nixpkgs.nixlore.dev>
References: <597485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597485/commits/3c672bdace781cc552300d179f256f9900b0ff6a
X-GitHub-Login: ttoino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (deepseek-v4.1-flash-1017)
---
 pkgs/by-name/op/opencode/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index b73213d2903c..60cc32af978b 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -1,4 +1,5 @@
 {
+  alsa-lib,
   lib,
   stdenv,
   bun,
@@ -6,6 +7,7 @@
   fetchFromGitHub,
   installShellFiles,
   libxcb,
+  libpulseaudio,
   makeBinaryWrapper,
   models-dev,
   nodejs,
@@ -188,6 +190,12 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           stdenv.cc.cc
           wayland
+          # OpenTUI's audio engine enables only the ALSA and PulseAudio
+          # miniaudio backends on Linux, and both are loaded at runtime with
+          # dlopen. Without them the engine fails to initialise and every
+          # attention sound is silently dropped.
+          alsa-lib
+          libpulseaudio
           # OpenTUI dlopens libxcb for its X11 clipboard fallback when the
           # Wayland compositor does not expose a data-control protocol
           # (e.g. GNOME/Mutter).
