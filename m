From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: add `fdkAacSupport` flag
Date: Tue, 17 Nov 2026 23:47:32 +0000
Message-ID: <589689.patch.2f2c4c51d25b@nixpkgs.nixlore.dev>
In-Reply-To: <589689@nixpkgs.nixlore.dev>
References: <589689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589689/commits/2f2c4c51d25bd39f759ead71cdced03297858b39
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `fdkAacSupport`, allowing to disable the bluetooth AAC codec, whose
dependency `fdk_aac` has patent restrictions.

Assisted-by: Claude:claude-fable-5-2

Signed-off-by: cinereal <cinereal@riseup.net>
---
 pkgs/by-name/pi/pipewire/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
index 1e6a30c41eec..02ce05494d00 100644
--- a/pkgs/by-name/pi/pipewire/package.nix
+++ b/pkgs/by-name/pi/pipewire/package.nix
@@ -45,6 +45,7 @@
   ffmpeg-headless,
   fftwFloat,
   bluezSupport ? stdenv.hostPlatform.isLinux,
+  fdkAacSupport ? bluezSupport,
   bluez,
   sbc,
   libfreeaptx,
@@ -194,9 +195,9 @@ stdenv.mkDerivation (finalAttrs: {
     libfreeaptx
     liblc3
     sbc
-    fdk_aac
     spandsp
   ]
+  ++ lib.optional (bluezSupport && fdkAacSupport) fdk_aac
   ++ lib.optional ffadoSupport ffado
   ++ lib.optional stdenv.hostPlatform.isLinux libselinux
   ++ lib.optional onnxruntimeSupport onnxruntime
@@ -242,6 +243,7 @@ stdenv.mkDerivation (finalAttrs: {
     # source code is not easily obtainable
     (lib.mesonEnable "bluez5-codec-lc3plus" false)
     (lib.mesonEnable "bluez5-codec-lc3" bluezSupport)
+    (lib.mesonEnable "bluez5-codec-aac" (bluezSupport && fdkAacSupport))
     (lib.mesonEnable "bluez5-codec-ldac" (bluezSupport && ldacbtSupport))
     (lib.mesonEnable "bluez5-codec-ldac-dec" (bluezSupport && ldacbtSupport))
     (lib.mesonEnable "opus" true)
