From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] webrtc-audio-processing: explicitly specify C++17 for abseil-cpp
Date: Fri, 24 Jul 2026 15:00:11 +0000
Message-ID: <545260.patch.6aa36277ff21@nixpkgs.nixlore.dev>
In-Reply-To: <545260@nixpkgs.nixlore.dev>
References: <545260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545260/commits/6aa36277ff21777cb112cbeb2c0a13a2395e3754
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abseil exposes different interfaces depending on what is available in
`std` in a given C++ standard. gcc 16 defaults to C++20, thus causing
the default abseil-cpp to expose a different interface than the one
webrtc-audio-processing (built with C++17) expects. this leads to a
great deal of "error: 'partial_ordering' has not been declared in 'std'"
and similar originating from abseil's types/compare.h. thus, we
explicitly override abseil to specify the desired C++ standard.
---
 pkgs/by-name/we/webrtc-audio-processing/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
index 6dfea3582b92..a063b174b249 100644
--- a/pkgs/by-name/we/webrtc-audio-processing/package.nix
+++ b/pkgs/by-name/we/webrtc-audio-processing/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   fetchpatch,
-  abseil-cpp,
+  abseil-cpp_202601,
   meson,
   ninja,
   pkg-config,
@@ -46,7 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   propagatedBuildInputs = [
-    abseil-cpp
+    # webrtc-audio-processing specifies C++17, so abseil must match. Otherwise,
+    # abseil exposes a different (incompatible) interface based on the default
+    # C++ standard of the compiler.
+    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/d0569cfa50c1858ee279d77b3fc8870be6902441/meson.build#L7
+    (abseil-cpp_202601.override { cxxStandard = "17"; })
   ];
 
   mesonFlags =
