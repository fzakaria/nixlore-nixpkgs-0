From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webrtc-audio-processing_1: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 19:07:25 +0000
Message-ID: <595734.patch.fc70751b8ac9@nixpkgs.nixlore.dev>
In-Reply-To: <595734@nixpkgs.nixlore.dev>
References: <595734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595734/commits/fc70751b8ac983bb99da8ff99ff5a5a5d254dc80
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../by-name/we/webrtc-audio-processing_1/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webrtc-audio-processing_1/package.nix b/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
index 969f9eb373a0..04602cd7adb0 100644
--- a/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
+++ b/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
@@ -7,6 +7,7 @@
   meson,
   ninja,
   pkg-config,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.freedesktop.org";
     owner = "pulseaudio";
     repo = "webrtc-audio-processing";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8CDt4kMt2Owzyv22dqWIcFuHeg4Y3FxB405cLw3FZ+g=";
   };
 
@@ -55,15 +56,24 @@ stdenv.mkDerivation (finalAttrs: {
     abseil-cpp
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   env = lib.optionalAttrs stdenv.hostPlatform.isx86_32 {
     # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5
     NIX_CFLAGS_COMPILE = "-msse2";
   };
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     homepage = "https://www.freedesktop.org/software/pulseaudio/webrtc-audio-processing";
     description = "More Linux packaging friendly copy of the AudioProcessing module from the WebRTC project";
     license = lib.licenses.bsd3;
+    pkgConfigModules = [
+      "webrtc-audio-coding-1"
+      "webrtc-audio-processing-1"
+    ];
     platforms =
       lib.intersectLists
         # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/meson.build
