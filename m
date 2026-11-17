From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] zlcompressor: 0.5.0 -> 0.6.1
Date: Tue, 17 Nov 2026 12:14:28 +0000
Message-ID: <589490.patch.47c23c0e887a@nixpkgs.nixlore.dev>
In-Reply-To: <589490@nixpkgs.nixlore.dev>
References: <589490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589490/commits/47c23c0e887aeb8931ee6c69f8338aee33d8aec2
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/zl/zlcompressor/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zl/zlcompressor/package.nix b/pkgs/by-name/zl/zlcompressor/package.nix
index 612bf0897f42..232f723084cb 100644
--- a/pkgs/by-name/zl/zlcompressor/package.nix
+++ b/pkgs/by-name/zl/zlcompressor/package.nix
@@ -18,6 +18,7 @@
   freetype,
   libxcursor,
   libxext,
+  libxi,
   libxinerama,
   libxrandr,
   libjack2,
@@ -26,13 +27,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "zlcompressor";
-  version = "0.5.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "ZL-Audio";
     repo = "ZLCompressor";
     tag = finalAttrs.version;
-    hash = "sha256-vSGadtUm6AEWEaNr3gCybEtc7NY3s3SQi8UVXoRsKCA=";
+    hash = "sha256-jDa6idXiLm8y2svdiC0vZLcopfoBe8mFAGcY3SCwHyA=";
     fetchSubmodules = true;
   };
 
@@ -54,16 +55,23 @@ clangStdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libxcursor
     libxext
+    libxi
     libxinerama
     libxrandr
     libjack2
   ];
 
   # JUCE dlopen's these at runtime, crashes without them
+  # -lXi is essential: JUCE requests the unversioned
+  # "libXi.so", which no host has already loaded, and when that dlopen fails
+  # JUCE still believes XInput2 is present (the stub for the missing
+  # XIQueryVersion returns 0, which equals Success), so it discards all core
+  # pointer events and the GUI stops responding to the mouse entirely.
   env = lib.optionalAttrs clangStdenv.hostPlatform.isLinux {
     NIX_LDFLAGS = toString [
       "-lX11"
       "-lXext"
+      "-lXi"
       "-lXcursor"
       "-lXinerama"
       "-lXrandr"
