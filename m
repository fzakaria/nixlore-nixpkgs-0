From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] speechd: add pipewire as audio output method
Date: Fri, 17 Jul 2026 19:50:07 +0000
Message-ID: <543036.patch.3d8a0abc9688@nixpkgs.nixlore.dev>
In-Reply-To: <543036@nixpkgs.nixlore.dev>
References: <543036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543036/commits/3d8a0abc968841d20985b5a112cfba7f06130462
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added withPipewire.
- Modified `with-default-audio-output-method` to only include enabled
  audio systems.

Assisted-by: Claude Sonnet 4.6 Low
---
 pkgs/by-name/sp/speechd/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index d7f3b1b0af39..3461bf57b645 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -25,6 +25,8 @@
   withAlsa ? false,
   alsa-lib,
   withOss ? false,
+  withPipewire ? false,
+  pipewire,
   withFlite ? true,
   flite,
   withEspeak ? true,
@@ -97,6 +99,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withAlsa [
     alsa-lib
   ]
+  ++ lib.optionals withPipewire [
+    pipewire
+  ]
   ++ lib.optionals withEspeak [
     espeak
     sonic
@@ -116,10 +121,20 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--sysconfdir=/etc"
     # Audio method falls back from left to right.
-    "--with-default-audio-method=\"libao,pulse,alsa,oss\""
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
     "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user"
   ]
+  ++ [
+    ''--with-default-audio-method="${
+      lib.concatStringsSep "," (
+        lib.optional withLibao "libao"
+        ++ lib.optional withPulse "pulse"
+        ++ lib.optional withAlsa "alsa"
+        ++ lib.optional withPipewire "pipewire"
+        ++ lib.optional withOss "oss"
+      )
+    }"''
+  ]
   ++ lib.optionals withPulse [
     "--with-pulse"
   ]
@@ -132,6 +147,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withOss [
     "--with-oss"
   ]
+  ++ lib.optionals withPipewire [
+    "--with-pipewire"
+  ]
   ++ lib.optionals withEspeak [
     "--with-espeak-ng"
   ]
