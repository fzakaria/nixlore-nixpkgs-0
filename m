From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mumble, murmur: drop config.* feature-flag options
Date: Wed, 10 Jun 2026 23:03:11 +0000
Message-ID: <530537.patch.ebf238f0871b@nixpkgs.nixlore.dev>
In-Reply-To: <530537@nixpkgs.nixlore.dev>
References: <530537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530537/commits/ebf238f0871b4172a8c04e6c5fae009d04588e4d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stop reading the config.mumble.jackSupport, config.mumble.speechdSupport
and config.murmur.iceSupport Nixpkgs configuration options. These
per-package config flags are a deprecated pattern; the feature toggles are
now configured exclusively via `.override`, e.g.
`mumble.override { jackSupport = true; }` or
`murmur.override { iceSupport = false; }`.

Documented as a backward incompatibility in the 26.11 release notes.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 .../manual/release-notes/rl-2611.section.md   |  3 +++
 pkgs/by-name/mu/mumble/package.nix            | 19 +++++++++----------
 pkgs/by-name/mu/murmur/package.nix            |  3 +--
 3 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4f3ce80f917a..11bec0aed9cd 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -30,6 +30,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The `mumble` and `murmur` packages no longer read the `config.mumble.jackSupport`, `config.mumble.speechdSupport` and `config.murmur.iceSupport` Nixpkgs configuration options.
+  Configure these feature flags through `.override` instead, for example `mumble.override { jackSupport = true; }` or `murmur.override { iceSupport = false; }`.
+
 - `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set `boot.kernelParams = [ "vga=0x317" "nomodeset" ];` directly.
 
 - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
diff --git a/pkgs/by-name/mu/mumble/package.nix b/pkgs/by-name/mu/mumble/package.nix
index e22d44441151..ad30485f48f8 100644
--- a/pkgs/by-name/mu/mumble/package.nix
+++ b/pkgs/by-name/mu/mumble/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  config,
   fetchFromGitHub,
   pkg-config,
   qt5,
@@ -16,7 +15,6 @@
   speexdsp,
   protobuf,
   libcap,
-  alsa-lib,
   python3,
   rnnoise,
   nixosTests,
@@ -28,20 +26,21 @@
   nlohmann_json,
   xar,
   makeBinaryWrapper,
-  zeroc-ice,
-  speechd-minimal,
-  libpulseaudio,
-  pipewire,
-  libjack2,
   # Which Mumble component to build. The `murmur` (server) and
   # `mumble-overlay` packages are derived from this one via `.override`.
   type ? "mumble",
   alsaSupport ? stdenv.hostPlatform.isLinux,
-  iceSupport ? config.murmur.iceSupport or true,
-  jackSupport ? config.mumble.jackSupport or false,
+  alsa-lib,
+  iceSupport ? false,
+  zeroc-ice,
+  jackSupport ? false,
+  libjack2,
   pipewireSupport ? stdenv.hostPlatform.isLinux,
+  pipewire,
   pulseSupport ? true,
-  speechdSupport ? config.mumble.speechdSupport or false,
+  libpulseaudio,
+  speechdSupport ? false,
+  speechd-minimal,
 }:
 
 let
diff --git a/pkgs/by-name/mu/murmur/package.nix b/pkgs/by-name/mu/murmur/package.nix
index e98c033f33bc..a406180857e1 100644
--- a/pkgs/by-name/mu/murmur/package.nix
+++ b/pkgs/by-name/mu/murmur/package.nix
@@ -1,7 +1,6 @@
 {
   mumble,
-  config,
-  iceSupport ? config.murmur.iceSupport or true,
+  iceSupport ? true,
 }@args:
 
 mumble.override (
