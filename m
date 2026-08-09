From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] eq10q: drop
Date: Sun, 09 Aug 2026 15:06:47 +0000
Message-ID: <550819.patch.45f16894c42f@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/45f16894c42fc867be4aabfb8b23f17f1c0e5abf
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the deprecated gtk2 via gtkmm2.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/eq/eq10q/package.nix | 80 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 80 deletions(-)
 delete mode 100644 pkgs/by-name/eq/eq10q/package.nix

diff --git a/pkgs/by-name/eq/eq10q/package.nix b/pkgs/by-name/eq/eq10q/package.nix
deleted file mode 100644
index f4018eed6217..000000000000
--- a/pkgs/by-name/eq/eq10q/package.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  cmake,
-  fftw,
-  gtkmm2,
-  libxcb,
-  lv2,
-  pkg-config,
-  libxdmcp,
-  libpthread-stubs,
-  libxshmfence,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "eq10q";
-  version = "2.2";
-  src = fetchurl {
-    url = "mirror://sourceforge/project/eq10q/eq10q-${finalAttrs.version}.tar.gz";
-    sha256 = "16mhcav8gwkp29k9ki4dlkajlcgh1i2wvldabxb046d37dq4qzrk";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    fftw
-    gtkmm2
-    libxcb
-    lv2
-    libpthread-stubs
-    libxdmcp
-    libxshmfence
-  ];
-
-  patches = [
-    (fetchpatch {
-      # glibc 2.27 compatibility
-      url = "https://sources.debian.org/data/main/e/eq10q/2.2~repack0-2.1/debian/patches/05-pow10.patch";
-      sha256 = "07b0wf6k4xqgigv4h095bzfaw8r218wa36r9w1817jcys13r6c5r";
-    })
-  ];
-
-  postPatch = ''
-    # Fix build with lv2 1.18: https://sourceforge.net/p/eq10q/bugs/23/
-    find . -type f -exec fgrep -q LV2UI_Descriptor {} \; \
-      -exec sed -i {} -e 's/const _\?LV2UI_Descriptor/const LV2UI_Descriptor/' \;
-
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  fixupPhase = ''
-    mkdir -p $out/lib
-    mv $out/usr/local/lib/* $out/lib/
-    rm -R $out/usr
-  '';
-
-  meta = {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-    description = "LV2 EQ plugins and more, with 64 bit processing";
-    longDescription = ''
-      Up to 10-Bands parametric equalizer with mono and stereo versions.
-      Versatile noise-gate plugin with mono and stereo versions.
-      Compressor plugin with mono and stereo versions.
-      BassUp plugin - Enhanceing the bass guitar sound or other low frequency sounding instruments.
-      Improved high frequency response for peaking filter (in equalizers).
-      64 bits floating point internal audio processing.
-      Nice GUI with powerful metering for every plugin.
-    '';
-    homepage = "https://eq10q.sourceforge.net/";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 65bfeedf2c7b..a7a351aeec94 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -768,6 +768,7 @@ mapAliases {
   enyo-doom = throw "'enyo-doom' has been renamed to/replaced by 'enyo-launcher'"; # Converted to throw 2025-10-27
   epapirus-icon-theme = throw "'epapirus-icon-theme' has been removed because 'papirus-icon-theme' no longer supports building with elementaryOS icon support"; # Added 2025-06-15
   epick = throw "'epick' has been removed as it has been unmaintained upstream since November 2022"; # Added 2026-02-07
+  eq10q = throw "'eq10q' has been removed as it depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   equilux-theme = throw "'equilux-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   eris-go = throw "'eris-go' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   eriscmd = throw "'eriscmd' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
