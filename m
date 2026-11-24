From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] crystfel: devendor deps
Date: Tue, 24 Nov 2026 11:42:00 +0000
Message-ID: <592532.patch.1ed9414b82a6@nixpkgs.nixlore.dev>
In-Reply-To: <592532@nixpkgs.nixlore.dev>
References: <592532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592532/commits/1ed9414b82a65e030c4b7e4bde92ae44404f6be6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libccp4-use-hardcoded-syminfo-lib.patch   |  40 ----
 pkgs/by-name/cr/crystfel/package.nix          | 215 +-----------------
 2 files changed, 8 insertions(+), 247 deletions(-)
 delete mode 100644 pkgs/by-name/cr/crystfel/libccp4-use-hardcoded-syminfo-lib.patch

diff --git a/pkgs/by-name/cr/crystfel/libccp4-use-hardcoded-syminfo-lib.patch b/pkgs/by-name/cr/crystfel/libccp4-use-hardcoded-syminfo-lib.patch
deleted file mode 100644
index 1806d9b2b9da..000000000000
--- a/pkgs/by-name/cr/crystfel/libccp4-use-hardcoded-syminfo-lib.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/ccp4/csymlib.c b/ccp4/csymlib.c
-index 76bc70b..3616121 100644
---- a/ccp4/csymlib.c
-+++ b/ccp4/csymlib.c
-@@ -136,25 +136,7 @@ CCP4SPG *ccp4spg_load_spacegroup(const int numspg, const int ccp4numspg,
-     }
-   }
- 
--  /* Open the symop file: */
--  if (!(symopfile = getenv("SYMINFO"))) {
--    if (debug)
--      printf("Environment variable SYMINFO not set ... guessing location of symmetry file. \n");
--    if (!(ccp4dir = getenv("CLIBD"))) {
--      printf("Environment variable CLIBD not set ... big trouble! \n");
--      return NULL;
--    }
--
--    symopfile = ccp4_utils_malloc((strlen(ccp4dir)+22)*sizeof(char));
--    strcpy(symopfile,ccp4_utils_joinfilenames(ccp4dir,"syminfo.lib"));
--    symopfile[strlen(ccp4dir)+21] = '\0';
--    ccp4printf(1," SYMINFO file set to %s \n",symopfile);
--  } else {
--    if (debug) {
--      ccp4printf(1,"\n Spacegroup information obtained from library file: \n");
--      ccp4printf(1," Logical Name: SYMINFO   Filename: %s\n\n",symopfile);
--    }
--  }
-+  symopfile = NIX_PROVIDED_SYMOP_FILE;
- 
-   filein = fopen(symopfile,"r");
-   if (!filein) {
-@@ -162,8 +144,6 @@ CCP4SPG *ccp4spg_load_spacegroup(const int numspg, const int ccp4numspg,
-     return NULL;
-   }
- 
--  if (!(getenv("SYMINFO"))) free(symopfile);
--
-   parser = ccp4_parse_start(20);
-   if (parser == NULL) 
-     ccp4_signal(CSYM_ERRNO(CSYMERR_ParserFail),"ccp4spg_load_spacegroup",NULL);
diff --git a/pkgs/by-name/cr/crystfel/package.nix b/pkgs/by-name/cr/crystfel/package.nix
index 625a13bb5fd1..7c8f7ea3fe5c 100644
--- a/pkgs/by-name/cr/crystfel/package.nix
+++ b/pkgs/by-name/cr/crystfel/package.nix
@@ -1,24 +1,20 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchFromGitHub,
   fetchFromGitLab,
-  fetchpatch,
-  fetchzip,
-  cmake,
-  lz4,
-  gfortran,
-  bzip2,
   hdf5,
   gsl,
-  unzip,
   makeWrapper,
-  zlib,
+  millepede-ii,
+  hdf5-external-filter-plugins,
+  fdip,
+  pinkindexer,
+  xgandalf,
+  libccp4,
+  mosflm,
   meson,
   ninja,
   pandoc,
-  eigen,
   pkg-config,
   wrapGAppsHook3,
   flex,
@@ -37,201 +33,6 @@
   withBitshuffle ? true,
 }:
 
-let
-  libccp4 = stdenv.mkDerivation rec {
-    pname = "libccp4";
-    version = "8.0.0";
-    src = fetchurl {
-      url = "https://ftp.ccp4.ac.uk/opensource/libccp4-${version}.tar.gz";
-      hash = "sha256-y4E66GYSoIZjKd6rfO6W6sVz2BvlskA0HUD5rVMi/y0=";
-    };
-    nativeBuildInputs = [
-      meson
-      ninja
-    ];
-    buildInputs = [
-      hdf5
-      gsl
-    ];
-
-    configureFlags = [ "FFLAGS=-fallow-argument-mismatch" ];
-
-    # libccp4 tries to read syminfo.lib by looking at an environment variable, which hinders reproducibility.
-    # We hard-code this by providing a little patch and then passing the absolute path to syminfo.lib as a
-    # preprocessor flag.
-    env.NIX_CFLAGS_COMPILE = "-DNIX_PROVIDED_SYMOP_FILE=\"${placeholder "out"}/share/ccp4/syminfo.lib\"";
-
-    patches = [
-      ./libccp4-use-hardcoded-syminfo-lib.patch
-    ];
-
-    postPatch =
-      let
-        mesonPatch = fetchzip {
-          url = "https://wrapdb.mesonbuild.com/v2/libccp4c_8.0.0-1/get_patch#somefile.zip";
-          hash = "sha256-ohskfKh+972Pl56KtwAeWwHtAaAFNpCzz5vZBAI/vdU=";
-        };
-      in
-      ''
-        cp ${mesonPatch}/meson.build .
-
-        substituteInPlace ccp4/library_utils.c \
-          --replace-fail "  int putenv ();" "  int putenv (char *);"
-      '';
-  };
-  # This is the statically-linked, pre-built binary of mosflm. Compiling it ourselves turns out to be very difficult
-  # since the build process is very hard-coded for a specific machine, architecture, and libraries.
-  mosflm =
-    let
-      version = "7.4.0";
-      src =
-        if stdenv.hostPlatform.isDarwin then
-          fetchurl {
-            url = "https://www.mrc-lmb.cam.ac.uk/harry/imosflm/ver${
-              builtins.replaceStrings [ "." ] [ "" ] version
-            }/downloads/imosflm-${version}-osx-64.zip";
-            hash = "sha256-+FxiBmIj7Uzed0lGIkPQdiDfefTnM+ZALaZyASydYP8=";
-          }
-        else
-          fetchurl {
-            url = "https://www.mrc-lmb.cam.ac.uk/harry/imosflm/ver${
-              builtins.replaceStrings [ "." ] [ "" ] version
-            }/downloads/imosflm-${version}-linux-64.zip";
-            hash = "sha256-2we0K09W31LKgn9SHLGti50EA/zhbX+CWWuQGCSKW18=";
-          };
-    in
-    stdenv.mkDerivation {
-      pname = "mosflm";
-
-      inherit version src;
-
-      dontBuild = true;
-
-      nativeBuildInputs = [
-        unzip
-        makeWrapper
-      ];
-
-      # mosflm statically links against its own libccp4, which as the syminfo.lib environment variable problem.
-      # Here, we circumvent it by creating a little wrapper script that calls mosflm after setting the SYMINFO variable.
-      installPhase = ''
-        mkdir -p $out/bin
-        cp bin/mosflm $out/bin/mosflm-raw
-        makeWrapper $out/bin/mosflm-raw $out/bin/mosflm --set SYMINFO ${libccp4}/share/syminfo.lib --add-flags -n
-      '';
-    };
-
-  xgandalf = stdenv.mkDerivation rec {
-    pname = "xgandalf";
-    version = "8a63600ec778b155031adc3c151424aaced6a0cc";
-    src = fetchFromGitLab {
-      owner = "thomas.white";
-      repo = "xgandalf";
-      domain = "gitlab.desy.de";
-      rev = version;
-      hash = "sha256-DPHU0UF0vxoROu5L4r4RLgFJMnuBSNqT5umNMl5dgvQ=";
-    };
-
-    nativeBuildInputs = [
-      meson
-      pkg-config
-      ninja
-    ];
-    buildInputs = [ eigen ];
-  };
-
-  pinkIndexer = stdenv.mkDerivation rec {
-    pname = "pinkindexer";
-    version = "85f3883f8c1fe98a03e5f3d371f2da4fee97894e";
-    src = fetchFromGitLab {
-      owner = "thomas.white";
-      repo = "pinkIndexer";
-      domain = "gitlab.desy.de";
-      rev = version;
-      hash = "sha256-9xyB69RUbT8Sgbbj/DRLrqZMfvQqzZJtLrvnwk4bVF8=";
-    };
-
-    nativeBuildInputs = [
-      meson
-      pkg-config
-      ninja
-    ];
-    buildInputs = [ eigen ];
-  };
-
-  fdip = stdenv.mkDerivation rec {
-    pname = "fdip";
-    version = "631792e90ed2c3e226dce77bf97917305293ac66";
-    src = fetchFromGitLab {
-      owner = "thomas.white";
-      repo = "fdip";
-      domain = "gitlab.desy.de";
-      rev = version;
-      hash = "sha256-7hFaPwLGzitwHwaaYIp2kVCUreo6ILwbQqYPAyyiDNU=";
-    };
-
-    nativeBuildInputs = [
-      meson
-      ninja
-      pkg-config
-    ];
-    buildInputs = [ eigen ];
-  };
-
-  hdf5-external-filter-plugins = stdenv.mkDerivation {
-    pname = "HDF5-External-Filter-Plugins";
-    version = "0.1.0";
-    src = fetchFromGitHub {
-      owner = "nexusformat";
-      repo = "HDF5-External-Filter-Plugins";
-      rev = "49e3b65eca772bca77af13ba047d8b577673afba";
-      hash = "sha256-bEzfWdZuHmb0PDzCqy8Dey4tLtq+4coO0sT0GzqrTYI=";
-    };
-
-    patches = [
-      (fetchpatch {
-        url = "https://github.com/spanezz/HDF5-External-Filter-Plugins/commit/6b337fe36da97a3ef72354393687ce3386c0709d.patch";
-        hash = "sha256-wnBEdL/MjEyRHPwaVtuhzY+DW1AFeaUQUmIXh+JaRHo=";
-      })
-    ];
-
-    postPatch = ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail "cmake_minimum_required(VERSION 3.0.0)" \
-                       "cmake_minimum_required(VERSION 3.10)"
-    '';
-
-    nativeBuildInputs = [ cmake ];
-    buildInputs = [
-      hdf5
-      lz4
-      bzip2
-    ];
-
-    cmakeFlags = [
-      "-DENABLE_BITSHUFFLE_PLUGIN=yes"
-      "-DENABLE_LZ4_PLUGIN=yes"
-      "-DENABLE_BZIP2_PLUGIN=yes"
-    ];
-  };
-
-  millepede-ii = stdenv.mkDerivation rec {
-    pname = "millepede-ii";
-    version = "04-13-06";
-    src = fetchFromGitLab {
-      owner = "claus.kleinwort";
-      repo = "millepede-ii";
-      domain = "gitlab.desy.de";
-      rev = "V${version}";
-      hash = "sha256-VMj6vmoNJ76zD9BZEPaohOTGUqe7wmA4P6H9R+Yl1jI=";
-    };
-
-    nativeBuildInputs = [ gfortran ];
-    buildInputs = [ zlib ];
-
-    makeFlags = [ "PREFIX=$(out)" ];
-  };
-in
 stdenv.mkDerivation rec {
   pname = "crystfel";
   version = "0.13.0";
@@ -264,7 +65,7 @@ stdenv.mkDerivation rec {
     ocl-icd
     libccp4
     mosflm
-    pinkIndexer
+    pinkindexer
     xgandalf
     pandoc
   ]
