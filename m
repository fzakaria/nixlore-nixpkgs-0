From: "Coca" <coca16622@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] space-station-14-launcher: fix audio libraries for bundled SDL2
Date: Sat, 03 Jan 2026 13:34:48 +0000
Message-ID: <476596.patch.da616a5cd98b@nixpkgs.nixlore.dev>
In-Reply-To: <476596@nixpkgs.nixlore.dev>
References: <476596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476596/commits/da616a5cd98bbb7d5b8a1153f3adebdddd57a03a
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Audio libraries now have to be included manually as SDL2 was bundled into the launcher and thusly has them no longer provided through it.

(cherry picked from commit 7e482f30473feb045084b03aed8e786ba2e27124)

Reason: version cannot be used for playing SS14 due to being too outdated
---
 .../sp/space-station-14-launcher/package.nix  | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index e1a02b008761..431cf922b9b8 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  stdenv,
+  config,
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
@@ -16,7 +18,6 @@
   libXrandr,
   fontconfig,
   glew,
-  SDL2,
   glfw,
   glibc,
   libGL,
@@ -30,6 +31,15 @@
   zlib,
   glib,
   gdk-pixbuf,
+  alsa-lib,
+  libjack2,
+  pipewire,
+  libpulseaudio,
+  alsaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  jackSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  pipewireSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  pulseaudioSupport ?
+    config.pulseaudio or stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   soundfont-fluid,
 
   # Path to set ROBUST_SOUNDFONT_OVERRIDE to, essentially the default soundfont used.
@@ -100,7 +110,6 @@ buildDotnetModule rec {
     libXrandr
 
     glfw
-    SDL2
     glibc
     libGL
     openal
@@ -111,7 +120,6 @@ buildDotnetModule rec {
   runtimeDeps = [
     # Required by the game.
     glfw
-    SDL2
     glibc
     libGL
     openal
@@ -139,7 +147,11 @@ buildDotnetModule rec {
     glew
 
     # TODO: Figure out dependencies for CEF support.
-  ];
+  ]
+  ++ lib.optional alsaSupport alsa-lib
+  ++ lib.optional jackSupport libjack2
+  ++ lib.optional pipewireSupport pipewire
+  ++ lib.optional pulseaudioSupport libpulseaudio;
 
   # ${soundfont-path} is escaped here:
   # https://github.com/NixOS/nixpkgs/blob/d29975d32b1dc7fe91d5cb275d20f8f8aba399ad/pkgs/build-support/setup-hooks/make-wrapper.sh#L126C35-L126C45
