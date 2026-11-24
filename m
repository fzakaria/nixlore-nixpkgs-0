From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libccp4: init at 8.0.0
Date: Tue, 24 Nov 2026 11:41:56 +0000
Message-ID: <592532.patch.5483077edd66@nixpkgs.nixlore.dev>
In-Reply-To: <592532@nixpkgs.nixlore.dev>
References: <592532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592532/commits/5483077edd661340c157a286d4797b96442c9889
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libccp4-use-hardcoded-syminfo-lib.patch   | 40 +++++++++++
 pkgs/by-name/li/libccp4/package.nix           | 66 +++++++++++++++++++
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/li/libccp4/libccp4-use-hardcoded-syminfo-lib.patch
 create mode 100644 pkgs/by-name/li/libccp4/package.nix

diff --git a/pkgs/by-name/li/libccp4/libccp4-use-hardcoded-syminfo-lib.patch b/pkgs/by-name/li/libccp4/libccp4-use-hardcoded-syminfo-lib.patch
new file mode 100644
index 000000000000..1806d9b2b9da
--- /dev/null
+++ b/pkgs/by-name/li/libccp4/libccp4-use-hardcoded-syminfo-lib.patch
@@ -0,0 +1,40 @@
+diff --git a/ccp4/csymlib.c b/ccp4/csymlib.c
+index 76bc70b..3616121 100644
+--- a/ccp4/csymlib.c
++++ b/ccp4/csymlib.c
+@@ -136,25 +136,7 @@ CCP4SPG *ccp4spg_load_spacegroup(const int numspg, const int ccp4numspg,
+     }
+   }
+ 
+-  /* Open the symop file: */
+-  if (!(symopfile = getenv("SYMINFO"))) {
+-    if (debug)
+-      printf("Environment variable SYMINFO not set ... guessing location of symmetry file. \n");
+-    if (!(ccp4dir = getenv("CLIBD"))) {
+-      printf("Environment variable CLIBD not set ... big trouble! \n");
+-      return NULL;
+-    }
+-
+-    symopfile = ccp4_utils_malloc((strlen(ccp4dir)+22)*sizeof(char));
+-    strcpy(symopfile,ccp4_utils_joinfilenames(ccp4dir,"syminfo.lib"));
+-    symopfile[strlen(ccp4dir)+21] = '\0';
+-    ccp4printf(1," SYMINFO file set to %s \n",symopfile);
+-  } else {
+-    if (debug) {
+-      ccp4printf(1,"\n Spacegroup information obtained from library file: \n");
+-      ccp4printf(1," Logical Name: SYMINFO   Filename: %s\n\n",symopfile);
+-    }
+-  }
++  symopfile = NIX_PROVIDED_SYMOP_FILE;
+ 
+   filein = fopen(symopfile,"r");
+   if (!filein) {
+@@ -162,8 +144,6 @@ CCP4SPG *ccp4spg_load_spacegroup(const int numspg, const int ccp4numspg,
+     return NULL;
+   }
+ 
+-  if (!(getenv("SYMINFO"))) free(symopfile);
+-
+   parser = ccp4_parse_start(20);
+   if (parser == NULL) 
+     ccp4_signal(CSYM_ERRNO(CSYMERR_ParserFail),"ccp4spg_load_spacegroup",NULL);
diff --git a/pkgs/by-name/li/libccp4/package.nix b/pkgs/by-name/li/libccp4/package.nix
new file mode 100644
index 000000000000..55683ca4adcc
--- /dev/null
+++ b/pkgs/by-name/li/libccp4/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchzip,
+  meson,
+  ninja,
+  hdf5,
+  gsl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libccp4";
+  version = "8.0.0";
+
+  src = fetchurl {
+    url = "https://ftp.ccp4.ac.uk/opensource/libccp4-${finalAttrs.version}.tar.gz";
+    hash = "sha256-y4E66GYSoIZjKd6rfO6W6sVz2BvlskA0HUD5rVMi/y0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    hdf5
+    gsl
+  ];
+
+  configureFlags = [ "FFLAGS=-fallow-argument-mismatch" ];
+
+  # libccp4 tries to read syminfo.lib by looking at an environment variable, which hinders reproducibility.
+  # We hard-code this by providing a little patch and then passing the absolute path to syminfo.lib as a
+  # preprocessor flag.
+  env.NIX_CFLAGS_COMPILE = "-DNIX_PROVIDED_SYMOP_FILE=\"${placeholder "out"}/share/ccp4/syminfo.lib\"";
+
+  patches = [
+    ./libccp4-use-hardcoded-syminfo-lib.patch
+  ];
+
+  postPatch =
+    let
+      mesonPatch = fetchzip {
+        url = "https://wrapdb.mesonbuild.com/v2/libccp4c_8.0.0-1/get_patch#somefile.zip";
+        hash = "sha256-ohskfKh+972Pl56KtwAeWwHtAaAFNpCzz5vZBAI/vdU=";
+      };
+    in
+    ''
+      cp ${mesonPatch}/meson.build .
+
+      substituteInPlace ccp4/library_utils.c \
+        --replace-fail "  int putenv ();" "  int putenv (char *);"
+    '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Software for Macromolecular X-Ray Crystallography";
+    homepage = "https://www.ccp4.ac.uk/";
+    license = lib.licenses.free;
+    maintainers = with lib.maintainers; [ pmiddend ];
+    platforms = lib.platforms.unix;
+  };
+})
