From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifyd: Use stdenvNoCC instead of stdenv
Date: Tue, 31 Mar 2026 13:04:14 +0000
Message-ID: <505345.patch.539146772e02@nixpkgs.nixlore.dev>
In-Reply-To: <505345@nixpkgs.nixlore.dev>
References: <505345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505345/commits/539146772e02821943fe79d29feea8fafd4b2239
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C compiler and linker are not required to build, so use stdenvNoCC.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/sp/spotifyd/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index 295b34fcda6f..f38201d10e14 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   config,
   alsa-lib,
   cmake,
@@ -14,11 +14,11 @@
   portaudio,
   rustPlatform,
   testers,
-  withALSA ? stdenv.hostPlatform.isLinux,
-  withJack ? stdenv.hostPlatform.isLinux,
-  withMpris ? stdenv.hostPlatform.isLinux,
-  withPortAudio ? stdenv.hostPlatform.isDarwin,
-  withPulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  withALSA ? stdenvNoCC.hostPlatform.isLinux,
+  withJack ? stdenvNoCC.hostPlatform.isLinux,
+  withMpris ? stdenvNoCC.hostPlatform.isLinux,
+  withPortAudio ? stdenvNoCC.hostPlatform.isDarwin,
+  withPulseAudio ? config.pulseaudio or stdenvNoCC.hostPlatform.isLinux,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -41,9 +41,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
+    lib.optionals stdenvNoCC.hostPlatform.isLinux [ openssl ]
     # The `dbus_mpris` feature works on other platforms, but only requires `dbus` on Linux
-    ++ lib.optional (withMpris && stdenv.hostPlatform.isLinux) dbus
+    ++ lib.optional (withMpris && stdenvNoCC.hostPlatform.isLinux) dbus
     ++ lib.optional (withALSA || withJack) alsa-lib
     ++ lib.optional withJack libjack2
     ++ lib.optional withPulseAudio libpulseaudio
@@ -60,7 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ++ lib.optional withPortAudio "portaudio_backend"
     ++ lib.optional withPulseAudio "pulseaudio_backend";
 
-  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+  checkFlags = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
     # `assertion failed: shell.is_some()`
     # Internally it's trying to query the user's shell through `dscl`. This is bad
     # https://github.com/Spotifyd/spotifyd/blob/8777c67988508d3623d3f6b81c9379fb071ac7dd/src/utils.rs#L45-L47
