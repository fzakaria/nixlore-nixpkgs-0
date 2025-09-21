From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flint: Move to by-name
Date: Sun, 21 Sep 2025 20:21:29 +0000
Message-ID: <445050.patch.2088c727470a@nixpkgs.nixlore.dev>
In-Reply-To: <445050@nixpkgs.nixlore.dev>
References: <445050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445050/commits/2088c727470acbef55bcc029e77078cd913b3dff
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flint/checkPhase.patch        |  26 +++++
 pkgs/by-name/fl/flint/package.nix             | 105 ++++++++++++++++++
 pkgs/development/libraries/flint/3.nix        | 105 ------------------
 .../libraries/flint/checkPhase.patch          |  26 -----
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   4 -
 6 files changed, 132 insertions(+), 135 deletions(-)
 create mode 100644 pkgs/by-name/fl/flint/checkPhase.patch
 create mode 100644 pkgs/by-name/fl/flint/package.nix
 delete mode 100644 pkgs/development/libraries/flint/3.nix
 delete mode 100644 pkgs/development/libraries/flint/checkPhase.patch

diff --git a/pkgs/by-name/fl/flint/checkPhase.patch b/pkgs/by-name/fl/flint/checkPhase.patch
new file mode 100644
index 000000000000..19de1b1f1e20
--- /dev/null
+++ b/pkgs/by-name/fl/flint/checkPhase.patch
@@ -0,0 +1,26 @@
+https://github.com/flintlib/flint/pull/2411
+
+From 9957b17e6b08bd57790f7da1344b4d92eefc0b38 Mon Sep 17 00:00:00 2001
+From: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
+Date: Sun, 21 Sep 2025 15:58:57 -0400
+Subject: [PATCH] Fix duplicate symbols linker error
+
+When I run `make check` I get linker errors without
+this patch
+---
+ src/double_interval.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/double_interval.h b/src/double_interval.h
+index a423257db2..5f685c283f 100644
+--- a/src/double_interval.h
++++ b/src/double_interval.h
+@@ -13,7 +13,7 @@
+ #define DOUBLE_INTERVAL_H
+ 
+ #ifdef DOUBLE_INTERVAL_INLINES_C
+-#define DOUBLE_INTERVAL_INLINE
++#define DOUBLE_INTERVAL_INLINE static
+ #else
+ #define DOUBLE_INTERVAL_INLINE static inline
+ #endif
diff --git a/pkgs/by-name/fl/flint/package.nix b/pkgs/by-name/fl/flint/package.nix
new file mode 100644
index 000000000000..a49d3165cf54
--- /dev/null
+++ b/pkgs/by-name/fl/flint/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  windows,
+  autoconf,
+  automake,
+  gettext,
+  libtool,
+  gmp,
+  mpfr,
+  ntl,
+  blas,
+  lapack,
+  boehmgc,
+  openblas ? null,
+  withBlas ? true,
+  withNtl ? !ntl.meta.broken,
+  withGc ? false,
+}:
+
+assert
+  withBlas
+  -> openblas != null && blas.implementation == "openblas" && lapack.implementation == "openblas";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flint";
+  version = "3.3.1";
+
+  src = fetchurl {
+    url = "https://flintlib.org/download/flint-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ZNcOUTB2z6lx4EELWMHaXTURKRPppWtE4saBtFnT6vs=";
+  };
+
+  patches = [
+    # Remove once/if https://github.com/flintlib/flint/pull/2411 is merged
+    # Required or else during the check phase the build fails while
+    # linking a test due to duplicate symbol errors
+    ./checkPhase.patch
+  ];
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoconf
+    automake
+    gettext
+    libtool
+  ];
+
+  propagatedBuildInputs = [
+    mpfr
+  ];
+
+  buildInputs = [
+    gmp
+  ]
+  ++ lib.optionals withBlas [
+    openblas
+  ]
+  ++ lib.optionals withNtl [
+    ntl
+  ]
+  ++ lib.optionals withGc [
+    boehmgc
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    windows.pthreads
+  ];
+
+  # We're not using autoreconfHook because flint's bootstrap
+  # script calls autoreconf, among other things.
+  preConfigure = ''
+    echo "Executing bootstrap.sh"
+    ./bootstrap.sh
+  '';
+
+  configureFlags = [
+    "--with-gmp=${gmp}"
+    "--with-mpfr=${mpfr}"
+  ]
+  ++ lib.optionals withBlas [
+    "--with-blas=${openblas}"
+  ]
+  ++ lib.optionals withNtl [
+    "--with-ntl=${ntl}"
+  ]
+  ++ lib.optionals withGc [
+    "--with-gc=${boehmgc}"
+  ];
+
+  enableParallelBuilding = true;
+  enableParallelChecking = true;
+  doCheck = true;
+
+  meta = {
+    description = "Fast Library for Number Theory";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.smasher164 ];
+    teams = [ lib.teams.sage ];
+    platforms = lib.platforms.all;
+    homepage = "https://www.flintlib.org/";
+    downloadPage = "https://www.flintlib.org/downloads.html";
+  };
+})
diff --git a/pkgs/development/libraries/flint/3.nix b/pkgs/development/libraries/flint/3.nix
deleted file mode 100644
index 921b89be7005..000000000000
--- a/pkgs/development/libraries/flint/3.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  windows,
-  autoconf,
-  automake,
-  gettext,
-  libtool,
-  gmp,
-  mpfr,
-  ntl,
-  blas,
-  lapack,
-  boehmgc,
-  openblas ? null,
-  withBlas ? true,
-  withNtl ? !ntl.meta.broken,
-  withGc ? false,
-}:
-
-assert
-  withBlas
-  -> openblas != null && blas.implementation == "openblas" && lapack.implementation == "openblas";
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "flint3";
-  version = "3.3.1";
-
-  src = fetchurl {
-    url = "https://flintlib.org/download/flint-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ZNcOUTB2z6lx4EELWMHaXTURKRPppWtE4saBtFnT6vs=";
-  };
-
-  patches = [
-    # Remove once/if https://github.com/flintlib/flint/pull/2411 is merged
-    # Required or else during the check phase the build fails while
-    # linking a test due to duplicate symbol errors
-    ./checkPhase.patch
-  ];
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoconf
-    automake
-    gettext
-    libtool
-  ];
-
-  propagatedBuildInputs = [
-    mpfr
-  ];
-
-  buildInputs = [
-    gmp
-  ]
-  ++ lib.optionals withBlas [
-    openblas
-  ]
-  ++ lib.optionals withNtl [
-    ntl
-  ]
-  ++ lib.optionals withGc [
-    boehmgc
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isMinGW [
-    windows.pthreads
-  ];
-
-  # We're not using autoreconfHook because flint's bootstrap
-  # script calls autoreconf, among other things.
-  preConfigure = ''
-    echo "Executing bootstrap.sh"
-    ./bootstrap.sh
-  '';
-
-  configureFlags = [
-    "--with-gmp=${gmp}"
-    "--with-mpfr=${mpfr}"
-  ]
-  ++ lib.optionals withBlas [
-    "--with-blas=${openblas}"
-  ]
-  ++ lib.optionals withNtl [
-    "--with-ntl=${ntl}"
-  ]
-  ++ lib.optionals withGc [
-    "--with-gc=${boehmgc}"
-  ];
-
-  enableParallelBuilding = true;
-  enableParallelChecking = true;
-  doCheck = true;
-
-  meta = {
-    description = "Fast Library for Number Theory";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = [ lib.maintainers.smasher164 ];
-    teams = [ lib.teams.sage ];
-    platforms = lib.platforms.all;
-    homepage = "https://www.flintlib.org/";
-    downloadPage = "https://www.flintlib.org/downloads.html";
-  };
-})
diff --git a/pkgs/development/libraries/flint/checkPhase.patch b/pkgs/development/libraries/flint/checkPhase.patch
deleted file mode 100644
index 19de1b1f1e20..000000000000
--- a/pkgs/development/libraries/flint/checkPhase.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-https://github.com/flintlib/flint/pull/2411
-
-From 9957b17e6b08bd57790f7da1344b4d92eefc0b38 Mon Sep 17 00:00:00 2001
-From: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
-Date: Sun, 21 Sep 2025 15:58:57 -0400
-Subject: [PATCH] Fix duplicate symbols linker error
-
-When I run `make check` I get linker errors without
-this patch
----
- src/double_interval.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/double_interval.h b/src/double_interval.h
-index a423257db2..5f685c283f 100644
---- a/src/double_interval.h
-+++ b/src/double_interval.h
-@@ -13,7 +13,7 @@
- #define DOUBLE_INTERVAL_H
- 
- #ifdef DOUBLE_INTERVAL_INLINES_C
--#define DOUBLE_INTERVAL_INLINE
-+#define DOUBLE_INTERVAL_INLINE static
- #else
- #define DOUBLE_INTERVAL_INLINE static inline
- #endif
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 043041e28f8f..dfe17d01e5fd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -900,6 +900,7 @@ mapAliases {
   flashrom-stable = flashprog; # Added 2024-03-01
   flatbuffers_2_0 = flatbuffers; # Added 2022-05-12
   flatcam = throw "flatcam has been removed because it is unmaintained since 2022 and doesn't support Python > 3.10"; # Added 2025-01-25
+  flint3 = flint; # Added 2025-09-21
   floorp = throw "floorp has been replaced with floorp-bin, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
   floorp-unwrapped = throw "floorp-unwrapped has been replaced with floorp-bin-unwrapped, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
   flow-editor = flow-control; # Added 2025-03-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3b820574ef8..722dba0348e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7446,10 +7446,6 @@ with pkgs;
   };
   fftwMpi = fftw.override { enableMpi = true; };
 
-  flint = flint3;
-
-  flint3 = callPackage ../development/libraries/flint/3.nix { };
-
   fltk13 = callPackage ../development/libraries/fltk { };
   fltk14 = callPackage ../development/libraries/fltk/1.4.nix { };
   fltk13-minimal = fltk13.override {
