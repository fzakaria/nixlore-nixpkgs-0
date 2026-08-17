From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sidplayfp: Build against system fmt
Date: Mon, 17 Aug 2026 05:00:02 +0000
Message-ID: <553523.patch.c5ec82ba516e@nixpkgs.nixlore.dev>
In-Reply-To: <553523@nixpkgs.nixlore.dev>
References: <553523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553523/commits/c5ec82ba516e0689b64c8e998a88f00403310deb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sidplayfp/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/si/sidplayfp/package.nix b/pkgs/by-name/si/sidplayfp/package.nix
index 2ccb58932a0b..5b47ed5737a8 100644
--- a/pkgs/by-name/si/sidplayfp/package.nix
+++ b/pkgs/by-name/si/sidplayfp/package.nix
@@ -11,6 +11,7 @@
   pulseSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
   autoreconfHook,
+  fmt,
   jack2,
   libpulseaudio,
   libsidplayfp,
@@ -77,6 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
           ]
         )
       }"
+  ''
+  # Ensure we don't accidentally fall back to the vendored fmt
+  + ''
+    rm -vr libs/fmt_internal
   '';
 
   strictDeps = true;
@@ -88,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    fmt
     libsidplayfp
   ]
   ++ lib.optionals alsaSupport [
@@ -100,6 +106,10 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
   ];
 
+  configureFlags = [
+    (lib.strings.withFeature true "system-fmt")
+  ];
+
   enableParallelBuilding = true;
 
   passthru = {
