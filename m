From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vt: build against system htslib and pcre2
Date: Sat, 31 Oct 2026 07:43:39 +0000
Message-ID: <581291.patch.d9163dda46d1@nixpkgs.nixlore.dev>
In-Reply-To: <581291@nixpkgs.nixlore.dev>
References: <581291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581291/commits/d9163dda46d15dec2d27f845c87d2020fb6980e9
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled htslib submodule is an April-2021 snapshot (pre-1.12) and
upstream has been dormant since May 2021, so nixpkgs htslib security
fixes would never reach the VCF/BCF/BAM parsing code shipped inside
this binary. Build against the system libraries instead:

- drop fetchSubmodules and the htscodecs version.h patch hack
- add htslib, pcre2 and openssl to buildInputs (the Makefile links
  -lz/-lcrypto explicitly)
- Makefile: LIBHTS -> -lhts, LIBPCRE2 -> -lpcre2-8, empty LIBDEFLATE,
  remove -I./lib/htslib and -I./lib/pcre2 so the vendored copies are
  no longer built
- define PCRE2_CODE_UNIT_WIDTH=8, required by modern pcre2 headers
- keep vendored Rmath/libsvm/tclap: they don't parse untrusted input
- add mimame as maintainer (htslib consumer)

Assisted-by: opencode:qwen3.8-flash
---
 pkgs/by-name/vt/vt/package.nix | 63 ++++++++++++++++++++++------------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/vt/vt/package.nix b/pkgs/by-name/vt/vt/package.nix
index 3def839a8eba..d8e796db39b3 100644
--- a/pkgs/by-name/vt/vt/package.nix
+++ b/pkgs/by-name/vt/vt/package.nix
@@ -1,47 +1,65 @@
 {
   lib,
   stdenv,
-  autoconf,
   bzip2,
   curl,
   fetchFromGitHub,
+  htslib,
+  openssl,
+  pcre2,
   xz,
   zlib,
 }:
-let
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vt";
+  version = "unstable-${lib.substring 0 7 finalAttrs.src.rev}";
 
   src = fetchFromGitHub {
     owner = "atks";
     repo = "vt";
     rev = "c6bd1591a23a1d116d52834a627c00bbf7ed4a64";
-    hash = "sha256-Y9Tq/kB8GpWAeCQyFm86bFTs5pEZtBp7LLjzmTMUPoU=";
-    fetchSubmodules = true;
+    hash = "sha256-VcV0CZbniDgHfV12ExOqd0v9Ha+6ErwkLl4CJD/uO+8=";
   };
-  version = "unstable-${lib.substring 0 7 src.rev}";
-in
-
-stdenv.mkDerivation {
-  pname = "vt";
-
-  inherit src version;
-
-  dontConfigure = true;
-
-  postPatch = ''
-    echo '#define HTSCODECS_VERSION_TEXT "${version}"' > lib/htslib/htscodecs/htscodecs/version.h
-  '';
 
   strictDeps = true;
 
-  nativeBuildInputs = [ autoconf ];
-
   buildInputs = [
+    htslib
+    pcre2
+    openssl
     zlib
     bzip2
     xz
     curl
   ];
 
+  dontConfigure = true;
+
+  # The Makefile builds and links frozen 2021 snapshots of htslib, pcre2 and
+  # libdeflate from lib/ - code that parses untrusted VCF/BCF/BAM input.
+  # Upstream is dormant, so link the system shared libraries instead: swap
+  # the .a variables for -lhts/-lpcre2-8 (libdeflate is pulled in by libhts
+  # itself), drop the vendored include dirs and build prerequisites, and
+  # define PCRE2_CODE_UNIT_WIDTH=8 as modern pcre2 headers require.
+  # The link line also passes -lz/-lbz2/-llzma/-lcurl/-lcrypto directly, so
+  # those libraries are explicit buildInputs instead of transitive ones.
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'INCLUDES = -I./lib -I. -I./lib/htslib -I./lib/Rmath -I./lib/pcre2' 'INCLUDES = -I./lib -I. -I./lib/Rmath' \
+      --replace-fail 'LIBHTS = lib/htslib/libhts.a' 'LIBHTS = -lhts' \
+      --replace-fail 'LIBPCRE2 = lib/pcre2/libpcre2.a' 'LIBPCRE2 = -lpcre2-8' \
+      --replace-fail 'LIBDEFLATE = lib/libdeflate/libdeflate.a' 'LIBDEFLATE =' \
+      --replace-fail 'CXXFLAGS = -pipe' 'CXXFLAGS = -DPCRE2_CODE_UNIT_WIDTH=8 -pipe' \
+      --replace-fail '$(TARGET) : ''${LIBHTS} ''${LIBRMATH} ''${LIBPCRE2}  ''${LIBSVM} $(TOOLOBJ)' '$(TARGET) : ''${LIBRMATH} ''${LIBSVM} $(TOOLOBJ)'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make CXX=${stdenv.cc.targetPrefix}c++ -j$NIX_BUILD_CORES
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
     install -Dm755 vt $out/bin/vt
@@ -54,8 +72,11 @@ stdenv.mkDerivation {
     description = "Tool set for short variant discovery in genetic sequence data";
     homepage = "https://github.com/atks/vt";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ rollf ];
+    maintainers = with lib.maintainers; [
+      mimame
+      rollf
+    ];
     mainProgram = "vt";
     platforms = lib.platforms.linux;
   };
-}
+})
