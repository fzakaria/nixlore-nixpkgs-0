From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] pulseaudio: skip libsndfile for libOnly builds
Date: Tue, 29 Sep 2026 02:58:17 +0000
Message-ID: <568091.patch.a8ca8c3c09cc@nixpkgs.nixlore.dev>
In-Reply-To: <568091@nixpkgs.nixlore.dev>
References: <568091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568091/commits/a8ca8c3c09cce7e7d3eb9624b5d841d8cd9a0d6e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b3e25653042f49bc630ba055a1e7a899411213c)
---
 pkgs/by-name/pu/pulseaudio/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index f075112b6869..f6b6db937bc5 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -110,7 +110,18 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # Fails in LXC containers where not all cores are enabled, where this setaffinity call will return EINVAL
     sed -i "/fail_unless(pthread_setaffinity_np/d" src/tests/once-test.c
-  '';
+  ''
+  + (lib.optionalString libOnly ''
+    # Disable the CLI tools when libonly
+    substituteInPlace src/meson.build \
+      --replace-fail "  'pulsecore/sndfile-util.c'," "" \
+      --replace-fail "iconv_dep, sndfile_dep, dbus_dep," "iconv_dep, dbus_dep," \
+      --replace-fail "subdir('utils')" ""
+    # libsndfile is only used in the daemon aned the CLI tools
+    substituteInPlace meson.build \
+      --replace-fail "sndfile_dep = dependency('sndfile', version : '>= 1.0.20')" \
+                     "sndfile_dep = declare_dependency()"
+  '');
 
   outputs = [
     "out"
@@ -134,7 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libtool
-    libsndfile # TODO: unused when libOnly but required by meson config
     soxr
     speexdsp
     check
@@ -152,6 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       fftwFloat
       libasyncns
+      libsndfile
       webrtc-audio-processing_1
     ]
     ++ lib.optional jackaudioSupport libjack2
@@ -248,7 +259,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
-  ] ++ lib.optionals (udevSupport && !libOnly) [
+  ]
+  ++ lib.optionals (udevSupport && !libOnly) [
     udevCheckHook
   ];
 
