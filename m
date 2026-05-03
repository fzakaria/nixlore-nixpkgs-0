From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidplayfp: 2.16.2 -> 3.1.0
Date: Sun, 03 May 2026 15:16:08 +0000
Message-ID: <516132.patch.199eb8233a01@nixpkgs.nixlore.dev>
In-Reply-To: <516132@nixpkgs.nixlore.dev>
References: <516132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516132/commits/199eb8233a01d76c7a74db229e9f5bb9f6336e75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/by-name/si/sidplayfp/package.nix | 66 ++++++++++++++++++++++-----
 1 file changed, 54 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/si/sidplayfp/package.nix b/pkgs/by-name/si/sidplayfp/package.nix
index 391414fec8b8..a11d90ef8189 100644
--- a/pkgs/by-name/si/sidplayfp/package.nix
+++ b/pkgs/by-name/si/sidplayfp/package.nix
@@ -6,29 +6,75 @@
   runCommand,
   testers,
   alsaSupport ? stdenv.hostPlatform.isLinux,
+  coreaudioSupport ? stdenv.hostPlatform.isDarwin,
+  jackSupport ? stdenv.hostPlatform.isUnix,
+  pulseSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
   autoreconfHook,
-  pulseSupport ? stdenv.hostPlatform.isLinux,
+  jack2,
   libpulseaudio,
   libsidplayfp,
   makeWrapper,
-  out123Support ? stdenv.hostPlatform.isDarwin,
-  mpg123,
   perl,
   pkg-config,
 }:
 
+let
+  miniaudioBackends = [
+    "NULL"
+  ]
+  ++ lib.optional alsaSupport "ALSA"
+  ++ lib.optional coreaudioSupport "COREAUDIO"
+  ++ lib.optional jackSupport "JACK"
+  ++ lib.optional pulseSupport "PULSEAUDIO";
+
+  miniaudioPkgconfigs =
+    lib.optional alsaSupport "alsa"
+    ++ lib.optional jackSupport "jack"
+    ++ lib.optional pulseSupport "libpulse";
+
+  miniaudioNeedsPkgconfigs = builtins.length miniaudioPkgconfigs > 0;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sidplayfp";
-  version = "2.16.2";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "sidplayfp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zvV1BIKkJF/UAZnSgHFqNSiioUH5iB8I7SDqnWQnGj0=";
+    hash = "sha256-wkZ/iJzz1QikNEaI00PFHaeewOrP+lYHF/iaws1aSro=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile.am \
+      --replace-fail \
+        'AM_CPPFLAGS =' \
+        "AM_CPPFLAGS = ${
+          toString (
+            [
+              # Don't use dlopen() for audio-related libraries
+              "-DMA_NO_RUNTIME_LINKING"
+
+              # Only selected backends
+              "-DMA_ENABLE_ONLY_SPECIFIC_BACKENDS"
+            ]
+            ++ map (backend: "-DMA_ENABLE_" + backend) miniaudioBackends
+            ++ lib.optionals miniaudioNeedsPkgconfigs [
+              "$(pkg-config --cflags ${toString miniaudioPkgconfigs})"
+            ]
+          )
+        }" \
+      --replace-fail 'src_sidplayfp_LDADD =' "src_sidplayfp_LDFLAGS = ${
+        toString (
+          lib.optionals miniaudioNeedsPkgconfigs [
+            "$(pkg-config --libs ${toString miniaudioPkgconfigs})"
+          ]
+          ++ lib.optionals coreaudioSupport [ "-framework CoreAudio" ]
+        )
+      }"
+  '';
+
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -43,15 +89,11 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals alsaSupport [
     alsa-lib
   ]
+  ++ lib.optionals jackSupport [
+    jack2
+  ]
   ++ lib.optionals pulseSupport [
     libpulseaudio
-  ]
-  ++ lib.optionals out123Support [
-    mpg123
-  ];
-
-  configureFlags = [
-    (lib.strings.withFeature out123Support "out123")
   ];
 
   enableParallelBuilding = true;
