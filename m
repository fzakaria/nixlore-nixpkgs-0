From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] pari: move to by-name
Date: Thu, 21 Aug 2025 16:51:31 +0000
Message-ID: <435614.patch.e63d260e7642@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/e63d260e7642c1f25fc4f1f8f342d09660730cad
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/pari/default.nix             | 86 -------------------
 pkgs/by-name/pa/pari/package.nix              | 86 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 86 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/applications/science/math/pari/default.nix
 create mode 100644 pkgs/by-name/pa/pari/package.nix

diff --git a/pkgs/applications/science/math/pari/default.nix b/pkgs/applications/science/math/pari/default.nix
deleted file mode 100644
index d51d6875cbc2..000000000000
--- a/pkgs/applications/science/math/pari/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gmp,
-  libX11,
-  libpthreadstubs,
-  perl,
-  readline,
-  texliveBasic,
-  withThread ? true,
-}:
-
-assert withThread -> libpthreadstubs != null;
-
-stdenv.mkDerivation rec {
-  pname = "pari";
-  version = "2.17.2";
-
-  src = fetchurl {
-    urls = [
-      "https://pari.math.u-bordeaux.fr/pub/pari/unix/${pname}-${version}.tar.gz"
-      # old versions are at the url below
-      "https://pari.math.u-bordeaux.fr/pub/pari/OLD/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz"
-    ];
-    hash = "sha256-fTBXj1z5exN6KB9FSNExqvwM3oa8/RDMHhvXKoHmUGE=";
-  };
-
-  buildInputs = [
-    gmp
-    libX11
-    perl
-    readline
-    texliveBasic
-  ]
-  ++ lib.optionals withThread [
-    libpthreadstubs
-  ];
-
-  configureScript = "./Configure";
-  configureFlags = [
-    "--with-gmp=${lib.getDev gmp}"
-    "--with-readline=${lib.getDev readline}"
-  ]
-  ++ lib.optional withThread "--mt=pthread";
-
-  preConfigure = ''
-    export LD=$CC
-  '';
-
-  makeFlags = [ "all" ];
-
-  meta = with lib; {
-    homepage = "http://pari.math.u-bordeaux.fr";
-    description = "Computer algebra system for high-performance number theory computations";
-    longDescription = ''
-      PARI/GP is a widely used computer algebra system designed for fast
-      computations in number theory (factorizations, algebraic number theory,
-      elliptic curves...), but also contains a large number of other useful
-      functions to compute with mathematical entities such as matrices,
-      polynomials, power series, algebraic numbers etc., and a lot of
-      transcendental functions. PARI is also available as a C library to allow
-      for faster computations.
-
-      Originally developed by Henri Cohen and his co-workers (Université
-      Bordeaux I, France), PARI is now under the GPL and maintained by Karim
-      Belabas with the help of many volunteer contributors.
-
-      - PARI is a C library, allowing fast computations.
-      - gp is an easy-to-use interactive shell giving access to the PARI
-        functions.
-      - GP is the name of gp's scripting language.
-      - gp2c, the GP-to-C compiler, combines the best of both worlds by
-        compiling GP scripts to the C language and transparently loading the
-        resulting functions into gp. (gp2c-compiled scripts will typically run
-        3 or 4 times faster.) gp2c currently only understands a subset of the
-        GP language.
-    '';
-    downloadPage = "http://pari.math.u-bordeaux.fr/download.html";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ertes ];
-    teams = [ teams.sage ];
-    platforms = platforms.linux ++ platforms.darwin;
-    mainProgram = "gp";
-  };
-}
diff --git a/pkgs/by-name/pa/pari/package.nix b/pkgs/by-name/pa/pari/package.nix
new file mode 100644
index 000000000000..d51d6875cbc2
--- /dev/null
+++ b/pkgs/by-name/pa/pari/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gmp,
+  libX11,
+  libpthreadstubs,
+  perl,
+  readline,
+  texliveBasic,
+  withThread ? true,
+}:
+
+assert withThread -> libpthreadstubs != null;
+
+stdenv.mkDerivation rec {
+  pname = "pari";
+  version = "2.17.2";
+
+  src = fetchurl {
+    urls = [
+      "https://pari.math.u-bordeaux.fr/pub/pari/unix/${pname}-${version}.tar.gz"
+      # old versions are at the url below
+      "https://pari.math.u-bordeaux.fr/pub/pari/OLD/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz"
+    ];
+    hash = "sha256-fTBXj1z5exN6KB9FSNExqvwM3oa8/RDMHhvXKoHmUGE=";
+  };
+
+  buildInputs = [
+    gmp
+    libX11
+    perl
+    readline
+    texliveBasic
+  ]
+  ++ lib.optionals withThread [
+    libpthreadstubs
+  ];
+
+  configureScript = "./Configure";
+  configureFlags = [
+    "--with-gmp=${lib.getDev gmp}"
+    "--with-readline=${lib.getDev readline}"
+  ]
+  ++ lib.optional withThread "--mt=pthread";
+
+  preConfigure = ''
+    export LD=$CC
+  '';
+
+  makeFlags = [ "all" ];
+
+  meta = with lib; {
+    homepage = "http://pari.math.u-bordeaux.fr";
+    description = "Computer algebra system for high-performance number theory computations";
+    longDescription = ''
+      PARI/GP is a widely used computer algebra system designed for fast
+      computations in number theory (factorizations, algebraic number theory,
+      elliptic curves...), but also contains a large number of other useful
+      functions to compute with mathematical entities such as matrices,
+      polynomials, power series, algebraic numbers etc., and a lot of
+      transcendental functions. PARI is also available as a C library to allow
+      for faster computations.
+
+      Originally developed by Henri Cohen and his co-workers (Université
+      Bordeaux I, France), PARI is now under the GPL and maintained by Karim
+      Belabas with the help of many volunteer contributors.
+
+      - PARI is a C library, allowing fast computations.
+      - gp is an easy-to-use interactive shell giving access to the PARI
+        functions.
+      - GP is the name of gp's scripting language.
+      - gp2c, the GP-to-C compiler, combines the best of both worlds by
+        compiling GP scripts to the C language and transparently loading the
+        resulting functions into gp. (gp2c-compiled scripts will typically run
+        3 or 4 times faster.) gp2c currently only understands a subset of the
+        GP language.
+    '';
+    downloadPage = "http://pari.math.u-bordeaux.fr/download.html";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ertes ];
+    teams = [ teams.sage ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "gp";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9fa5ae7a5043..e8fc02fac437 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15222,8 +15222,6 @@ with pkgs;
     };
   };
 
-  pari = callPackage ../applications/science/math/pari { };
-
   yacas = libsForQt5.callPackage ../applications/science/math/yacas { };
 
   yacas-gui = yacas.override {
