From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre: migrate to pkgs/by-name
Date: Thu, 14 May 2026 01:13:40 +0000
Message-ID: <519970.patch.e9b4b40df78a@nixpkgs.nixlore.dev>
In-Reply-To: <519970@nixpkgs.nixlore.dev>
References: <519970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519970/commits/e9b4b40df78ad55c9dec4635ed1c5b527495777f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcre/package.nix              | 101 ++++++++++++++++++
 .../by-name/pc/pcre/stacksize-detection.patch |  16 +++
 pkgs/development/libraries/pcre/default.nix   | 101 ------------------
 .../libraries/pcre/stacksize-detection.patch  |  16 ---
 pkgs/top-level/all-packages.nix               |   3 +-
 5 files changed, 118 insertions(+), 119 deletions(-)
 create mode 100644 pkgs/by-name/pc/pcre/package.nix
 create mode 100644 pkgs/by-name/pc/pcre/stacksize-detection.patch
 delete mode 100644 pkgs/development/libraries/pcre/default.nix
 delete mode 100644 pkgs/development/libraries/pcre/stacksize-detection.patch

diff --git a/pkgs/by-name/pc/pcre/package.nix b/pkgs/by-name/pc/pcre/package.nix
new file mode 100644
index 000000000000..a341256205eb
--- /dev/null
+++ b/pkgs/by-name/pc/pcre/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  updateAutotoolsGnuConfigScriptsHook,
+  pcre,
+  windows ? null,
+  # Disable jit on Apple Silicon, https://github.com/zherczeg/sljit/issues/51
+  enableJit ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
+  variant ? null,
+}:
+
+assert lib.elem variant [
+  null
+  "cpp"
+  "pcre32"
+];
+
+stdenv.mkDerivation rec {
+  pname =
+    "pcre"
+    + lib.optionalString (variant == "cpp") "-cpp"
+    + lib.optionalString (variant != "cpp" && variant != null) variant;
+  version = "8.45";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/pcre/pcre/${version}/pcre-${version}.tar.bz2";
+    sha256 = "sha256-Ta5v3NK7C7bDe1+Xwzwr6VTadDmFNpzdrDVG4yGL/7g=";
+  };
+
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+    "doc"
+    "man"
+  ];
+
+  hardeningDisable = lib.optional enableJit "shadowstack";
+
+  configureFlags = [
+    "--enable-unicode-properties"
+    "--disable-cpp"
+  ]
+  ++ lib.optional enableJit "--enable-jit=auto"
+  ++ lib.optional (variant != null) "--enable-${variant}";
+
+  patches = [
+    # https://bugs.exim.org/show_bug.cgi?id=2173
+    ./stacksize-detection.patch
+
+    # Fix segfaults & tests on powerpc64
+    (fetchpatch {
+      name = "sljit-ppc-icache-flush.patch";
+      url = "https://github.com/void-linux/void-packages/raw/d286e231ee680875ad8e80f90ea62e46f5edd812/srcpkgs/pcre/patches/ppc-icache-flush.patch";
+      hash = "sha256-pttmKwihLzKrAV6O4qVLp2pu4NwNJEFS/9Id8/b3nAU=";
+    })
+  ];
+
+  # necessary to build on FreeBSD native pending inclusion of
+  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
+  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+
+  preCheck = ''
+    patchShebangs RunGrepTest
+  '';
+
+  doCheck =
+    !(with stdenv.hostPlatform; isCygwin || isFreeBSD) && stdenv.hostPlatform == stdenv.buildPlatform;
+  # XXX: test failure on Cygwin
+  # we are running out of stack on both freeBSDs on Hydra
+
+  postFixup = ''
+    moveToOutput bin/pcre-config "$dev"
+  ''
+  + lib.optionalString (variant != null) ''
+    ln -sf -t "$out/lib/" '${pcre.out}'/lib/libpcre{,posix}.{so.*.*.*,*dylib,*a}
+  '';
+
+  meta = {
+    homepage = "https://www.pcre.org/";
+    description = "Library for Perl Compatible Regular Expressions";
+    license = lib.licenses.bsd3;
+
+    longDescription = ''
+      The PCRE library is a set of functions that implement regular
+      expression pattern matching using the same syntax and semantics as
+      Perl 5. PCRE has its own native API, as well as a set of wrapper
+      functions that correspond to the POSIX regular expression API. The
+      PCRE library is free, even for building proprietary software.
+    '';
+
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+    pkgConfigModules = [
+      "libpcre"
+      "libpcreposix"
+    ];
+  };
+}
diff --git a/pkgs/by-name/pc/pcre/stacksize-detection.patch b/pkgs/by-name/pc/pcre/stacksize-detection.patch
new file mode 100644
index 000000000000..4bc97069b1e2
--- /dev/null
+++ b/pkgs/by-name/pc/pcre/stacksize-detection.patch
@@ -0,0 +1,16 @@
+diff --git a/pcre_exec.c b/pcre_exec.c
+--- a/pcre_exec.c
++++ b/pcre_exec.c
+@@ -509,6 +509,12 @@
+                  (e.g. stopped by repeated call or recursion limit)
+ */
+ 
++#ifdef __GNUC__
++static int
++match(REGISTER PCRE_PUCHAR eptr, REGISTER const pcre_uchar *ecode,
++  PCRE_PUCHAR mstart, int offset_top, match_data *md, eptrblock *eptrb,
++  unsigned int rdepth) __attribute__((noinline,noclone));
++#endif
+ static int
+ match(REGISTER PCRE_PUCHAR eptr, REGISTER const pcre_uchar *ecode,
+   PCRE_PUCHAR mstart, int offset_top, match_data *md, eptrblock *eptrb,
diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
deleted file mode 100644
index a341256205eb..000000000000
--- a/pkgs/development/libraries/pcre/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  updateAutotoolsGnuConfigScriptsHook,
-  pcre,
-  windows ? null,
-  # Disable jit on Apple Silicon, https://github.com/zherczeg/sljit/issues/51
-  enableJit ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
-  variant ? null,
-}:
-
-assert lib.elem variant [
-  null
-  "cpp"
-  "pcre32"
-];
-
-stdenv.mkDerivation rec {
-  pname =
-    "pcre"
-    + lib.optionalString (variant == "cpp") "-cpp"
-    + lib.optionalString (variant != "cpp" && variant != null) variant;
-  version = "8.45";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/pcre/pcre/${version}/pcre-${version}.tar.bz2";
-    sha256 = "sha256-Ta5v3NK7C7bDe1+Xwzwr6VTadDmFNpzdrDVG4yGL/7g=";
-  };
-
-  outputs = [
-    "bin"
-    "dev"
-    "out"
-    "doc"
-    "man"
-  ];
-
-  hardeningDisable = lib.optional enableJit "shadowstack";
-
-  configureFlags = [
-    "--enable-unicode-properties"
-    "--disable-cpp"
-  ]
-  ++ lib.optional enableJit "--enable-jit=auto"
-  ++ lib.optional (variant != null) "--enable-${variant}";
-
-  patches = [
-    # https://bugs.exim.org/show_bug.cgi?id=2173
-    ./stacksize-detection.patch
-
-    # Fix segfaults & tests on powerpc64
-    (fetchpatch {
-      name = "sljit-ppc-icache-flush.patch";
-      url = "https://github.com/void-linux/void-packages/raw/d286e231ee680875ad8e80f90ea62e46f5edd812/srcpkgs/pcre/patches/ppc-icache-flush.patch";
-      hash = "sha256-pttmKwihLzKrAV6O4qVLp2pu4NwNJEFS/9Id8/b3nAU=";
-    })
-  ];
-
-  # necessary to build on FreeBSD native pending inclusion of
-  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
-
-  preCheck = ''
-    patchShebangs RunGrepTest
-  '';
-
-  doCheck =
-    !(with stdenv.hostPlatform; isCygwin || isFreeBSD) && stdenv.hostPlatform == stdenv.buildPlatform;
-  # XXX: test failure on Cygwin
-  # we are running out of stack on both freeBSDs on Hydra
-
-  postFixup = ''
-    moveToOutput bin/pcre-config "$dev"
-  ''
-  + lib.optionalString (variant != null) ''
-    ln -sf -t "$out/lib/" '${pcre.out}'/lib/libpcre{,posix}.{so.*.*.*,*dylib,*a}
-  '';
-
-  meta = {
-    homepage = "https://www.pcre.org/";
-    description = "Library for Perl Compatible Regular Expressions";
-    license = lib.licenses.bsd3;
-
-    longDescription = ''
-      The PCRE library is a set of functions that implement regular
-      expression pattern matching using the same syntax and semantics as
-      Perl 5. PCRE has its own native API, as well as a set of wrapper
-      functions that correspond to the POSIX regular expression API. The
-      PCRE library is free, even for building proprietary software.
-    '';
-
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-    pkgConfigModules = [
-      "libpcre"
-      "libpcreposix"
-    ];
-  };
-}
diff --git a/pkgs/development/libraries/pcre/stacksize-detection.patch b/pkgs/development/libraries/pcre/stacksize-detection.patch
deleted file mode 100644
index 4bc97069b1e2..000000000000
--- a/pkgs/development/libraries/pcre/stacksize-detection.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/pcre_exec.c b/pcre_exec.c
---- a/pcre_exec.c
-+++ b/pcre_exec.c
-@@ -509,6 +509,12 @@
-                  (e.g. stopped by repeated call or recursion limit)
- */
- 
-+#ifdef __GNUC__
-+static int
-+match(REGISTER PCRE_PUCHAR eptr, REGISTER const pcre_uchar *ecode,
-+  PCRE_PUCHAR mstart, int offset_top, match_data *md, eptrblock *eptrb,
-+  unsigned int rdepth) __attribute__((noinline,noclone));
-+#endif
- static int
- match(REGISTER PCRE_PUCHAR eptr, REGISTER const pcre_uchar *ecode,
-   PCRE_PUCHAR mstart, int offset_top, match_data *md, eptrblock *eptrb,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf311355aa45..17b811f21b5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7005,9 +7005,8 @@ with pkgs;
     openssl_4_0
     ;
 
-  pcre = callPackage ../development/libraries/pcre { };
   # pcre32 seems unused
-  pcre-cpp = res.pcre.override { variant = "cpp"; };
+  pcre-cpp = pcre.override { variant = "cpp"; };
 
   pcre2 = callPackage ../development/libraries/pcre2 { };
 
