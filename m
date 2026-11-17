From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] zlsplitter: 0.3.0 -> 0.4.0
Date: Tue, 17 Nov 2026 12:14:30 +0000
Message-ID: <589490.patch.47f3eb367475@nixpkgs.nixlore.dev>
In-Reply-To: <589490@nixpkgs.nixlore.dev>
References: <589490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589490/commits/47f3eb367475e165464b05720409db87610239cd
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/zl/zlsplitter/package.nix | 32 +++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/zl/zlsplitter/package.nix b/pkgs/by-name/zl/zlsplitter/package.nix
index 9caef5324e9b..7e1092f78dde 100644
--- a/pkgs/by-name/zl/zlsplitter/package.nix
+++ b/pkgs/by-name/zl/zlsplitter/package.nix
@@ -17,21 +17,36 @@
   freetype,
   libxcursor,
   libxext,
+  libxi,
   libxinerama,
   libxrandr,
   libjack2,
   lv2,
+  # Highway is built static-dispatch only upstream (HWY_COMPILE_ONLY_STATIC is
+  # forced ON), so exactly one ISA is baked in -- there is no runtime dispatch.
+  # Default to the portable baseline so the cached binary runs everywhere nixpkgs
+  # targets. Override for a faster *local* build, e.g.
+  #   zlequalizer.override { simdTarget = "AVX2"; }
+  # SSE4/AVX2 map to -march=x86-64-v2/v3 and will SIGILL on CPUs lacking that ISA,
+  # which is why this must not be raised for the binary cache.
+  simdTarget ? (if clangStdenv.hostPlatform.isAarch64 then "NEON" else "SSE2"),
 }:
+assert lib.assertOneOf "simdTarget" simdTarget [
+  "SSE2"
+  "SSE4"
+  "AVX2"
+  "NEON"
+];
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "zlsplitter";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "ZL-Audio";
     repo = "ZLSplitter";
     tag = finalAttrs.version;
-    hash = "sha256-QNTSxvp4trbdm6wbl0u187LTjRMIp1tvoo06+m2z+8Y=";
+    hash = "sha256-j6hPBFB8rPW5iSz9wvX9gKK9Vb/XIBWOyd0zkz0i4n0=";
     fetchSubmodules = true;
   };
 
@@ -52,6 +67,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libxcursor
     libxext
+    libxi
     libxinerama
     libxrandr
     libjack2
@@ -59,9 +75,15 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   env = lib.optionalAttrs clangStdenv.hostPlatform.isLinux {
     # JUCE dlopen's these at runtime, crashes without them
+    # -lXi is essential: JUCE requests the unversioned
+    # "libXi.so", which no host has already loaded, and when that dlopen fails
+    # JUCE still believes XInput2 is present (the stub for the missing
+    # XIQueryVersion returns 0, which equals Success), so it discards all core
+    # pointer events and the GUI stops responding to the mouse entirely.
     NIX_LDFLAGS = toString [
       "-lX11"
       "-lXext"
+      "-lXi"
       "-lXcursor"
       "-lXinerama"
       "-lXrandr"
@@ -79,10 +101,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   };
 
   cmakeFlags = [
-    # see: https://github.com/ZL-Audio/ZlEqualizer#clone-and-build
-    (lib.cmakeFeature "KFR_ARCHS" (
-      if clangStdenv.hostPlatform.isAarch64 then "neon64" else "sse2;avx;avx2"
-    ))
+    (lib.cmakeFeature "ZL_HWY_STATIC_TARGET" simdTarget)
     (lib.cmakeBool "ZL_JUCE_COPY_PLUGIN" false)
     # set the version for in the settings screen.
     (lib.cmakeFeature "FOOBAR_VERSION" "${finalAttrs.version}")
@@ -111,6 +130,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://zl-audio.github.io/plugins/zlsplitter/";
+    changelog = "https://github.com/ZL-Audio/ZLSplitter/releases/tag/${finalAttrs.version}";
     description = "Versatile splitter plugin for VST3, LV2 and standalone";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
