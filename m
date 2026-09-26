From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alac: drop
Date: Sat, 26 Sep 2026 14:48:02 +0000
Message-ID: <567178.patch.f037615fca37@nixpkgs.nixlore.dev>
In-Reply-To: <567178@nixpkgs.nixlore.dev>
References: <567178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567178/commits/f037615fca373033d0f19b8c886c807b4a323922
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is unmaintained and vulnerable
---
 pkgs/by-name/al/alac/package.nix           | 42 ----------------------
 pkgs/by-name/sh/shairport-sync/package.nix |  4 ---
 pkgs/top-level/aliases.nix                 |  1 +
 3 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/al/alac/package.nix

diff --git a/pkgs/by-name/al/alac/package.nix b/pkgs/by-name/al/alac/package.nix
deleted file mode 100644
index bb2d20b84405..000000000000
--- a/pkgs/by-name/al/alac/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  autoreconfHook,
-  fetchFromGitHub,
-  lib,
-  stdenv,
-  testers,
-  unstableGitUpdater,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "alac";
-  version = "0.0.7-unstable-2026-04-10";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "mikebrady";
-    repo = "alac";
-    rev = "5d8c5db0dfcadd5872f28e665cf4f4303447352a";
-    hash = "sha256-Wb6I5YHGvBVjVgOutICbRKH96odR3ZgmNS6HQedVahk=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
-
-  passthru = {
-    updateScript = unstableGitUpdater { };
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Apple Lossless Codec and Utility with Autotools";
-    homepage = "https://github.com/mikebrady/alac";
-    license = lib.licenses.asl20;
-    pkgConfigModules = [ "alac" ];
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ jopejoe1 ];
-  };
-})
diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 8c1f9f03eb6d..6451c02c06bc 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -26,7 +26,6 @@
   nix-update-script,
   pipewire,
   soxr,
-  alac,
   sndio,
   enableAvahi ? true,
   enableAirplay2 ? false,
@@ -44,7 +43,6 @@
   enableMqttClient ? true,
   enableDbus ? stdenv.hostPlatform.isLinux,
   enableSoxr ? true,
-  enableAlac ? !enableAirplay2, # airplay2 build uses ffmpeg for alac
   enableConvolution ? true,
   enableLibdaemon ? false,
   enableTinySVCmDNS ? true,
@@ -96,7 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optional enableJack libjack2
   ++ optional enableSoundio libsoundio
   ++ optional enableSoxr soxr
-  ++ optional enableAlac alac
   ++ optional enableConvolution libsndfile
   ++ optionals enableAirplay2 [
     libplist
@@ -130,7 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optional enableStdout "--with-stdout"
   ++ optional enablePipe "--with-pipe"
   ++ optional enableSoxr "--with-soxr"
-  ++ optional enableAlac "--with-apple-alac"
   ++ optional enableConvolution "--with-convolution"
   ++ optional enableDbus "--with-dbus-interface"
   ++ optional enableMetadata "--with-metadata"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1150da98a4da..f5d1e3ca68b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -287,6 +287,7 @@ mapAliases {
   akkoma-emoji = throw "'akkoma-emoji' has been renamed to/replaced by 'blobs_gg'"; # Converted to throw 2025-10-27
   akkoma-frontends.admin-fe = throw "'akkoma-frontends.admin-fe' has been renamed to/replaced by 'akkoma-admin-fe'"; # Converted to throw 2025-10-27
   akkoma-frontends.akkoma-fe = throw "'akkoma-frontends.akkoma-fe' has been renamed to/replaced by 'akkoma-fe'"; # Converted to throw 2025-10-27
+  alac = throw "'alac' has been removed, as it was unmaintained and contains several vulnerabilities"; # Added 2026-09-26
   alexandria = throw "'alexandria' has been removed as it was unmaintained upstream and depended on webkitgtk 4.0 and libsoup 2.4 via Tauri v1"; # Added 2026-06-07
   amazon-ecs-cli = throw "'amazon-ecs-cli' has been removed due to being unmaintained upstream"; # Added 2026-01-19
   amazon-qldb-shell = throw "'amazon-qldb-shell' has been removed due to being unmaintained upstream"; # Added 2025-07-30
