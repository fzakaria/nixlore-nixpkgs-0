From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.blt: init at 2.5.3
Date: Sun, 27 Sep 2026 21:22:16 +0000
Message-ID: <567657.patch.4b080c1c92fe@nixpkgs.nixlore.dev>
In-Reply-To: <567657@nixpkgs.nixlore.dev>
References: <567657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567657/commits/4b080c1c92fef8ae4e438e3fdbe3326a42ffd3ad
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds TCL BLT, a plotting library which LinuxCNC uses in various
places to provide graphs etc. The original library is long unmaintained
and incompatible with TCL 8.5 and 8.6, but the Debian maintainers
provide a patch series which makes it usable on _modern_ TCL.

Notably, none of the many forks of the original BLT library (see
https://wiki.tcl-lang.org/page/BLT for a list of them) works with
LinuxCNC, only the bespoke original with the Debian patches works.

Co-authored-by: Francesco Gazzetta <fgaz@fgaz.me>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 .../tcl-modules/by-name/bl/blt/package.nix    | 87 +++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/bl/blt/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
new file mode 100644
index 000000000000..ad7e82c920ac
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  libx11,
+  libxext,
+  tcl,
+  tk,
+}:
+
+let
+  inherit (lib.versions) majorMinor;
+in
+tcl.mkTclDerivation (finalAttrs: {
+  pname = "blt";
+  version = "2.5.3";
+
+  srcs = [
+    (fetchurl {
+      url = "mirror://sourceforge/wize/blt-src-${finalAttrs.version}.zip";
+      hash = "sha256-bsd49Y9g8X4kEVbQDn5sp5k4/0D9Yd99I83t/n7EmUM=";
+    })
+
+    # Debian maintains a hefty set of patches
+    (fetchurl {
+      url = "https://deb.debian.org/debian/pool/main/b/blt/blt_${finalAttrs.version}+dfsg-10.debian.tar.xz";
+      hash = "sha256-avJrs/uEvOp+Q1NNDYAQCACcoPKncXLeBil2K1/xAMo=";
+    })
+  ];
+
+  sourceRoot = "blt${majorMinor finalAttrs.version}";
+
+  prePatch = ''
+    mapfile -t debianPatches < <(sed '/^#/d;s|^|../debian/patches/|' ../debian/patches/series)
+    concatTo patches debianPatches
+  '';
+
+  postPatch = ''
+    substituteInPlace configure --replace-fail 'ac_cv_sizeof_void_p=0' \
+      'ac_cv_sizeof_void_p=${
+        if stdenv.hostPlatform.is32bit then
+          "4"
+        else if stdenv.hostPlatform.is64bit then
+          "8"
+        else
+          throw "tclPackages.blt only supports 32 bit and 64 bit"
+      }'
+  '';
+
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [
+    libx11
+    libxext
+    tcl
+    tk
+  ];
+
+  configureFlags = [
+    "--with-tk=${lib.getLib tk}/lib"
+    "--with-tkincls=${lib.getInclude tk}/include"
+    "--x-includes=${lib.getInclude libxext}/include"
+    "--x-libraries=${lib.getLib libx11}/lib"
+  ];
+
+  hardeningDisable = [
+    # Avoid
+    # *** buffer overflow detected ***: terminated
+    "fortify"
+  ];
+
+  # The makefiles use `mkdir` racy, and subsequent `mkdir foo` calls fail
+  enableParallelBuilding = false;
+
+  preFixup = ''
+    substituteInPlace $out/lib/blt${majorMinor finalAttrs.version}/pkgIndex.tcl \
+     --replace-fail '@BLT_PATCH_LEVEL@' ${lib.strings.escapeShellArg finalAttrs.version}
+  '';
+
+  meta = {
+    homepage = "https://sourceforge.net/projects/wize/";
+    description = "Graphics extension library for Tcl/Tk";
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [ wucke13 ];
+    broken = tcl.isTcl9 || stdenv.hostPlatform.isDarwin;
+  };
+})
