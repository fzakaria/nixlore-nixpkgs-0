From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sg-323: 1.1.1 -> 1.2.0
Date: Tue, 01 Dec 2026 17:56:41 +0000
Message-ID: <596204.patch.12e861b53753@nixpkgs.nixlore.dev>
In-Reply-To: <596204@nixpkgs.nixlore.dev>
References: <596204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596204/commits/12e861b53753be6159961a6ebd438ef131a185be
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sg-323/package.nix | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index ed237298c2fd..dfb8506bdb0f 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -12,22 +12,24 @@
   libxcursor,
   libxdmcp,
   libxext,
+  libxi,
   libxinerama,
   libxrandr,
   libxtst,
+  xinput,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SG-323";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "greyboxaudio";
     repo = "SG-323";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-7zqIWLF9gcqHFg2LYauvF+6qUTIohYC5vZEn76siS7o=";
+    hash = "sha256-rh39WakJbDjSJCE/RBAmJrSlJgR6sD5e8SNkbsFCdek=";
   };
 
   nativeBuildInputs = [
@@ -46,9 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
+    libxi
     libxinerama
     libxrandr
     libxtst
+    xinput
   ];
 
   enableParallelBuilding = true;
@@ -64,6 +68,24 @@ stdenv.mkDerivation (finalAttrs: {
     "-ffat-lto-objects"
   ]);
 
+  # JUCE dlopens these rather than linking them, so nothing lands in the
+  # RUNPATH otherwise. -lXi is essential: JUCE requests the unversioned
+  # "libXi.so", which no host has already loaded, and when that dlopen fails
+  # JUCE still believes XInput2 is present (the stub for the missing
+  # XIQueryVersion returns 0, which equals Success), so it discards all core
+  # pointer events and the GUI stops responding to the mouse entirely.
+  env.NIX_LDFLAGS = toString [
+    "-lX11"
+    "-lXcursor"
+    "-lXext"
+    "-lXi"
+    "-lXinerama"
+    "-lXrandr"
+  ];
+
+  # Fontconfig error: Cannot load default config file: No such file: (null)
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
+
   installPhase =
     let
       vst3Dir =
