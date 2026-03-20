From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] djgpp_i586: migrate to by-name
Date: Fri, 20 Mar 2026 23:32:49 +0000
Message-ID: <501790.patch.67c6d133296f@nixpkgs.nixlore.dev>
In-Reply-To: <501790@nixpkgs.nixlore.dev>
References: <501790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501790/commits/67c6d133296f7e184d13dc0587461148b364ce3f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djgpp_i586/package.nix       | 108 +++++++++++++++++++
 pkgs/by-name/dj/djgpp_i586/sources.nix       |  82 ++++++++++++++
 pkgs/development/compilers/djgpp/default.nix | 108 -------------------
 pkgs/development/compilers/djgpp/sources.nix |  82 --------------
 pkgs/top-level/all-packages.nix              |   4 -
 5 files changed, 190 insertions(+), 194 deletions(-)
 create mode 100644 pkgs/by-name/dj/djgpp_i586/package.nix
 create mode 100644 pkgs/by-name/dj/djgpp_i586/sources.nix
 delete mode 100644 pkgs/development/compilers/djgpp/default.nix
 delete mode 100644 pkgs/development/compilers/djgpp/sources.nix

diff --git a/pkgs/by-name/dj/djgpp_i586/package.nix b/pkgs/by-name/dj/djgpp_i586/package.nix
new file mode 100644
index 000000000000..4c85860603f9
--- /dev/null
+++ b/pkgs/by-name/dj/djgpp_i586/package.nix
@@ -0,0 +1,108 @@
+{
+  bison,
+  buildPackages,
+  curl,
+  fetchFromGitHub,
+  fetchurl,
+  file,
+  flex,
+  targetArchitecture ? "i586",
+  lib,
+  makeWrapper,
+  perl,
+  gcc14Stdenv,
+  texinfo,
+  unzip,
+  which,
+}:
+
+let
+  s = import ./sources.nix { inherit fetchurl fetchFromGitHub; };
+in
+assert lib.elem targetArchitecture [
+  "i586"
+  "i686"
+];
+gcc14Stdenv.mkDerivation rec {
+  pname = "djgpp";
+  version = s.gccVersion;
+  src = s.src;
+
+  patchPhase = ''
+    runHook prePatch
+    for f in "build-djgpp.sh" "script/${version}" "setenv/copyfile.sh"; do
+      substituteInPlace "$f" --replace '/usr/bin/env' '${buildPackages.coreutils}/bin/env'
+    done
+  ''
+  # i686 patches from https://github.com/andrewwutw/build-djgpp/issues/45#issuecomment-1484010755
+  # The build script unpacks some files so we can't patch ahead of time, instead patch the script
+  # to patch after it extracts
+
+  + lib.optionalString (targetArchitecture == "i686") ''
+    sed -i 's/i586/i686/g' setenv/setenv script/${version}
+    sed -i '/Building DXE tools./a sed -i "s/i586/i686/g" src/makefile.def src/dxe/makefile.dxe' script/${version}
+  ''
+  + ''
+    runHook postPatch
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    bison
+    curl
+    file
+    flex
+    perl
+    texinfo
+    unzip
+    which
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  # stripping breaks static libs, causing this when you attempt to compile a binary:
+  # error adding symbols: Archive has no index; run ranlib to add one
+  dontStrip = true;
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir download; pushd download
+    ln -s "${s.autoconf}"   "${s.autoconf.name}"
+    ln -s "${s.automake}"   "${s.automake.name}"
+    ln -s "${s.binutils}"   "${s.binutils.name}"
+    ln -s "${s.djcrossgcc}" "${s.djcrossgcc.name}"
+    ln -s "${s.djcrx}"      "${s.djcrx.name}"
+    ln -s "${s.djdev}"      "${s.djdev.name}"
+    ln -s "${s.djlsr}"      "${s.djlsr.name}"
+    ln -s "${s.gcc}"        "${s.gcc.name}"
+    ln -s "${s.gmp}"        "${s.gmp.name}"
+    ln -s "${s.mpc}"        "${s.mpc.name}"
+    ln -s "${s.mpfr}"       "${s.mpfr.name}"
+    popd
+    DJGPP_PREFIX=$out ./build-djgpp.sh ${version}
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    for f in dxegen dxe3gen dxe3res exe2coff stubify; do
+      cp -v "$out/${targetArchitecture}-pc-msdosdjgpp/bin/$f" "$out/bin"
+    done
+
+    for f in dxegen dxe3gen; do
+      wrapProgram $out/bin/$f --set DJDIR $out
+    done
+  '';
+
+  meta = {
+    description = "Complete 32-bit GNU-based development system for Intel x86 PCs running DOS";
+    homepage = "https://www.delorie.com/djgpp/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ hughobrien ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/dj/djgpp_i586/sources.nix b/pkgs/by-name/dj/djgpp_i586/sources.nix
new file mode 100644
index 000000000000..a17e34132506
--- /dev/null
+++ b/pkgs/by-name/dj/djgpp_i586/sources.nix
@@ -0,0 +1,82 @@
+let
+  # adapted from https://github.com/andrewwutw/build-djgpp/blob/master/script/12.1.0
+  gccVersion = "12.2.0";
+  binutilsVersion = "230";
+  djcrxVersion = "205";
+  djlsrVersion = "205";
+  djdevVersion = "205";
+  gmpVersion = "6.2.1";
+  mpfrVersion = "4.1.0";
+  mpcVersion = "1.2.1";
+  autoconfVersion = "2.69";
+  automakeVersion = "1.15.1";
+  djgppFtpMirror = "https://www.mirrorservice.org/sites/ftp.delorie.com/pub";
+  gnuFtpMirror = "https://www.mirrorservice.org/sites/ftp.gnu.org/gnu";
+in
+{ fetchFromGitHub, fetchurl }:
+{
+  inherit gccVersion;
+
+  src = fetchFromGitHub {
+    owner = "andrewwutw";
+    repo = "build-djgpp";
+    rev = "0dc28365825f853c3cc6ad0d8f10f8570bed5828";
+    hash = "sha256-L7ROTbnd/Ry/E9cP0N+l0y0cUzkkbC5B2aU9/r3rLQg=";
+  };
+
+  autoconf = fetchurl {
+    url = "${gnuFtpMirror}/autoconf/autoconf-${autoconfVersion}.tar.xz";
+    hash = "sha256-ZOvOyfisWySHElqGp3YNJZGsnh09vVlIljP53mKldoQ=";
+  };
+
+  automake = fetchurl {
+    url = "${gnuFtpMirror}/Automake/automake-${automakeVersion}.tar.xz";
+    hash = "sha256-r2ujkUIiBofFAPebSqLxgdmyTk+NjsSXzqS6JsZL7a8=";
+  };
+
+  binutils = fetchurl {
+    url = "${djgppFtpMirror}/djgpp/deleted/v2gnu/bnu${binutilsVersion}s.zip";
+    hash = "sha256-DSFQyFvswmP5/qYXbesFmUJ9tqEFJpILb0mGclfpXX0=";
+  };
+
+  djcrossgcc = fetchurl {
+    url = "${djgppFtpMirror}/djgpp/rpms/djcross-gcc-${gccVersion}/djcross-gcc-${gccVersion}.tar.bz2";
+    hash = "sha256-UL+wkeNv3LCQog0JigShIyBM7qJRqvN58Zitmti/BZM=";
+  };
+
+  djcrx = fetchurl {
+    url = "${djgppFtpMirror}/djgpp/current/v2/djcrx${djcrxVersion}.zip";
+    hash = "sha256-IidO2NXuV898zxYfXhaE/RwBkgaHJKfTThveFoBBymA=";
+  };
+
+  djdev = fetchurl {
+    url = "${djgppFtpMirror}/djgpp/current/v2/djdev${djdevVersion}.zip";
+    hash = "sha256-RVfftsFh0yZoCuX6cfAJisSUJaGxG5CgILgxYutwXdo=";
+  };
+
+  djlsr = fetchurl {
+    url = "${djgppFtpMirror}/djgpp/current/v2/djlsr${djlsrVersion}.zip";
+    hash = "sha256-gGkLbkT/i8bGCB/KH0+uuhWRxEkLdu8OyLNYR7ql3uo=";
+  };
+
+  gcc = fetchurl {
+    url = "${gnuFtpMirror}/gcc/gcc-${gccVersion}/gcc-${gccVersion}.tar.xz";
+    hash = "sha256-5UnPnPNZSgDie2WJ1DItcOByDN0hPzm+tBgeBpJiMP8=";
+  };
+
+  gmp = fetchurl {
+    url = "${gnuFtpMirror}/gmp/gmp-${gmpVersion}.tar.xz";
+    hash = "sha256-/UgpkSzd0S+EGBw0Ucx1K+IkZD6H+sSXtp7d2txJtPI=";
+  };
+
+  mpc = fetchurl {
+    url = "${gnuFtpMirror}/mpc/mpc-${mpcVersion}.tar.gz";
+    hash = "sha256-F1A9LDld/PEGtiLcFCaDwRmUMdCVNnxqrLpu7DA0BFk=";
+  };
+
+  mpfr = fetchurl {
+    url = "${gnuFtpMirror}/mpfr/mpfr-${mpfrVersion}.tar.xz";
+    hash = "sha256-DJij8XMv9spOppBVIHnanFl4ctMOluwoQU7iPJVVin8=";
+  };
+
+}
diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
deleted file mode 100644
index b9d90dbfd49a..000000000000
--- a/pkgs/development/compilers/djgpp/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  bison,
-  buildPackages,
-  curl,
-  fetchFromGitHub,
-  fetchurl,
-  file,
-  flex,
-  targetArchitecture ? "i586",
-  lib,
-  makeWrapper,
-  perl,
-  stdenv,
-  texinfo,
-  unzip,
-  which,
-}:
-
-let
-  s = import ./sources.nix { inherit fetchurl fetchFromGitHub; };
-in
-assert lib.elem targetArchitecture [
-  "i586"
-  "i686"
-];
-stdenv.mkDerivation rec {
-  pname = "djgpp";
-  version = s.gccVersion;
-  src = s.src;
-
-  patchPhase = ''
-    runHook prePatch
-    for f in "build-djgpp.sh" "script/${version}" "setenv/copyfile.sh"; do
-      substituteInPlace "$f" --replace '/usr/bin/env' '${buildPackages.coreutils}/bin/env'
-    done
-  ''
-  # i686 patches from https://github.com/andrewwutw/build-djgpp/issues/45#issuecomment-1484010755
-  # The build script unpacks some files so we can't patch ahead of time, instead patch the script
-  # to patch after it extracts
-
-  + lib.optionalString (targetArchitecture == "i686") ''
-    sed -i 's/i586/i686/g' setenv/setenv script/${version}
-    sed -i '/Building DXE tools./a sed -i "s/i586/i686/g" src/makefile.def src/dxe/makefile.dxe' script/${version}
-  ''
-  + ''
-    runHook postPatch
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  buildInputs = [
-    bison
-    curl
-    file
-    flex
-    perl
-    texinfo
-    unzip
-    which
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  # stripping breaks static libs, causing this when you attempt to compile a binary:
-  # error adding symbols: Archive has no index; run ranlib to add one
-  dontStrip = true;
-
-  buildPhase = ''
-    runHook preBuild
-    mkdir download; pushd download
-    ln -s "${s.autoconf}"   "${s.autoconf.name}"
-    ln -s "${s.automake}"   "${s.automake.name}"
-    ln -s "${s.binutils}"   "${s.binutils.name}"
-    ln -s "${s.djcrossgcc}" "${s.djcrossgcc.name}"
-    ln -s "${s.djcrx}"      "${s.djcrx.name}"
-    ln -s "${s.djdev}"      "${s.djdev.name}"
-    ln -s "${s.djlsr}"      "${s.djlsr.name}"
-    ln -s "${s.gcc}"        "${s.gcc.name}"
-    ln -s "${s.gmp}"        "${s.gmp.name}"
-    ln -s "${s.mpc}"        "${s.mpc.name}"
-    ln -s "${s.mpfr}"       "${s.mpfr.name}"
-    popd
-    DJGPP_PREFIX=$out ./build-djgpp.sh ${version}
-    runHook postBuild
-  '';
-
-  postInstall = ''
-    for f in dxegen dxe3gen dxe3res exe2coff stubify; do
-      cp -v "$out/${targetArchitecture}-pc-msdosdjgpp/bin/$f" "$out/bin"
-    done
-
-    for f in dxegen dxe3gen; do
-      wrapProgram $out/bin/$f --set DJDIR $out
-    done
-  '';
-
-  meta = {
-    description = "Complete 32-bit GNU-based development system for Intel x86 PCs running DOS";
-    homepage = "https://www.delorie.com/djgpp/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ hughobrien ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/development/compilers/djgpp/sources.nix b/pkgs/development/compilers/djgpp/sources.nix
deleted file mode 100644
index a17e34132506..000000000000
--- a/pkgs/development/compilers/djgpp/sources.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-let
-  # adapted from https://github.com/andrewwutw/build-djgpp/blob/master/script/12.1.0
-  gccVersion = "12.2.0";
-  binutilsVersion = "230";
-  djcrxVersion = "205";
-  djlsrVersion = "205";
-  djdevVersion = "205";
-  gmpVersion = "6.2.1";
-  mpfrVersion = "4.1.0";
-  mpcVersion = "1.2.1";
-  autoconfVersion = "2.69";
-  automakeVersion = "1.15.1";
-  djgppFtpMirror = "https://www.mirrorservice.org/sites/ftp.delorie.com/pub";
-  gnuFtpMirror = "https://www.mirrorservice.org/sites/ftp.gnu.org/gnu";
-in
-{ fetchFromGitHub, fetchurl }:
-{
-  inherit gccVersion;
-
-  src = fetchFromGitHub {
-    owner = "andrewwutw";
-    repo = "build-djgpp";
-    rev = "0dc28365825f853c3cc6ad0d8f10f8570bed5828";
-    hash = "sha256-L7ROTbnd/Ry/E9cP0N+l0y0cUzkkbC5B2aU9/r3rLQg=";
-  };
-
-  autoconf = fetchurl {
-    url = "${gnuFtpMirror}/autoconf/autoconf-${autoconfVersion}.tar.xz";
-    hash = "sha256-ZOvOyfisWySHElqGp3YNJZGsnh09vVlIljP53mKldoQ=";
-  };
-
-  automake = fetchurl {
-    url = "${gnuFtpMirror}/Automake/automake-${automakeVersion}.tar.xz";
-    hash = "sha256-r2ujkUIiBofFAPebSqLxgdmyTk+NjsSXzqS6JsZL7a8=";
-  };
-
-  binutils = fetchurl {
-    url = "${djgppFtpMirror}/djgpp/deleted/v2gnu/bnu${binutilsVersion}s.zip";
-    hash = "sha256-DSFQyFvswmP5/qYXbesFmUJ9tqEFJpILb0mGclfpXX0=";
-  };
-
-  djcrossgcc = fetchurl {
-    url = "${djgppFtpMirror}/djgpp/rpms/djcross-gcc-${gccVersion}/djcross-gcc-${gccVersion}.tar.bz2";
-    hash = "sha256-UL+wkeNv3LCQog0JigShIyBM7qJRqvN58Zitmti/BZM=";
-  };
-
-  djcrx = fetchurl {
-    url = "${djgppFtpMirror}/djgpp/current/v2/djcrx${djcrxVersion}.zip";
-    hash = "sha256-IidO2NXuV898zxYfXhaE/RwBkgaHJKfTThveFoBBymA=";
-  };
-
-  djdev = fetchurl {
-    url = "${djgppFtpMirror}/djgpp/current/v2/djdev${djdevVersion}.zip";
-    hash = "sha256-RVfftsFh0yZoCuX6cfAJisSUJaGxG5CgILgxYutwXdo=";
-  };
-
-  djlsr = fetchurl {
-    url = "${djgppFtpMirror}/djgpp/current/v2/djlsr${djlsrVersion}.zip";
-    hash = "sha256-gGkLbkT/i8bGCB/KH0+uuhWRxEkLdu8OyLNYR7ql3uo=";
-  };
-
-  gcc = fetchurl {
-    url = "${gnuFtpMirror}/gcc/gcc-${gccVersion}/gcc-${gccVersion}.tar.xz";
-    hash = "sha256-5UnPnPNZSgDie2WJ1DItcOByDN0hPzm+tBgeBpJiMP8=";
-  };
-
-  gmp = fetchurl {
-    url = "${gnuFtpMirror}/gmp/gmp-${gmpVersion}.tar.xz";
-    hash = "sha256-/UgpkSzd0S+EGBw0Ucx1K+IkZD6H+sSXtp7d2txJtPI=";
-  };
-
-  mpc = fetchurl {
-    url = "${gnuFtpMirror}/mpc/mpc-${mpcVersion}.tar.gz";
-    hash = "sha256-F1A9LDld/PEGtiLcFCaDwRmUMdCVNnxqrLpu7DA0BFk=";
-  };
-
-  mpfr = fetchurl {
-    url = "${gnuFtpMirror}/mpfr/mpfr-${mpfrVersion}.tar.xz";
-    hash = "sha256-DJij8XMv9spOppBVIHnanFl4ctMOluwoQU7iPJVVin8=";
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37bf885da105..60f96ea75f5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -335,10 +335,6 @@ with pkgs;
   dinghy = with python3Packages; toPythonApplication dinghy;
 
   djgpp = djgpp_i586;
-  djgpp_i586 = callPackage ../development/compilers/djgpp {
-    targetArchitecture = "i586";
-    stdenv = gcc14Stdenv;
-  };
   djgpp_i686 = lowPrio (
     callPackage ../development/compilers/djgpp {
       targetArchitecture = "i686";
