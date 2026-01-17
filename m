From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/32] {jemalloc,rust-jemalloc-sys}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:23 +0000
Message-ID: <480855.patch.40c073e19e7e@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/40c073e19e7ebce21bcdf7a338044a9536cad266
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/je/jemalloc/o3-to-o2.patch       | 15 +++
 pkgs/by-name/je/jemalloc/package.nix          | 91 +++++++++++++++++++
 pkgs/by-name/ru/rust-jemalloc-sys/package.nix | 33 +++++++
 .../libraries/jemalloc/default.nix            | 91 -------------------
 .../libraries/jemalloc/o3-to-o2.patch         | 15 ---
 pkgs/development/libraries/jemalloc/rust.nix  | 33 -------
 pkgs/top-level/all-packages.nix               |  3 -
 7 files changed, 139 insertions(+), 142 deletions(-)
 create mode 100644 pkgs/by-name/je/jemalloc/o3-to-o2.patch
 create mode 100644 pkgs/by-name/je/jemalloc/package.nix
 create mode 100644 pkgs/by-name/ru/rust-jemalloc-sys/package.nix
 delete mode 100644 pkgs/development/libraries/jemalloc/default.nix
 delete mode 100644 pkgs/development/libraries/jemalloc/o3-to-o2.patch
 delete mode 100644 pkgs/development/libraries/jemalloc/rust.nix

diff --git a/pkgs/by-name/je/jemalloc/o3-to-o2.patch b/pkgs/by-name/je/jemalloc/o3-to-o2.patch
new file mode 100644
index 000000000000..66a0310ad2de
--- /dev/null
+++ b/pkgs/by-name/je/jemalloc/o3-to-o2.patch
@@ -0,0 +1,15 @@
+diff --git a/configure.ac b/configure.ac
+index 1c9c5067..a0856b89 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -1372,8 +1372,8 @@ AC_SUBST([enable_debug])
+ dnl Only optimize if not debugging.
+ if test "x$enable_debug" = "x0" ; then
+   if test "x$GCC" = "xyes" ; then
+-    JE_CFLAGS_ADD([-O3])
+-    JE_CXXFLAGS_ADD([-O3])
++    JE_CFLAGS_ADD([-O2])
++    JE_CXXFLAGS_ADD([-O2])
+     JE_CFLAGS_ADD([-funroll-loops])
+   elif test "x$je_cv_msvc" = "xyes" ; then
+     JE_CFLAGS_ADD([-O2])
diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
new file mode 100644
index 000000000000..202195c152db
--- /dev/null
+++ b/pkgs/by-name/je/jemalloc/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  autogen,
+  autoconf,
+  automake,
+  # By default, jemalloc puts a je_ prefix onto all its symbols on OSX, which
+  # then stops downstream builds (mariadb in particular) from detecting it. This
+  # option should remove the prefix and give us a working jemalloc.
+  # Causes segfaults with some software (ex. rustc), but defaults to true for backward
+  # compatibility.
+  stripPrefix ? stdenv.hostPlatform.isDarwin,
+  disableInitExecTls ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jemalloc";
+  version = "5.3.0-unstable-2025-09-12";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "jemalloc";
+    rev = "c0889acb6c286c837530fdbeb96007b0dee8b776";
+    hash = "sha256-lBNgvUhuiRPgzr8JC4zSSCT2KpDBktBVX72zfvAEHvo=";
+  };
+
+  patches = [
+    # -O3 appears to introduce an unreproducibility where
+    # `rtree_read.constprop.0` shows up in some builds but
+    # not others, so we fall back to O2:
+    ./o3-to-o2.patch
+  ];
+
+  nativeBuildInputs = [
+    autogen
+    autoconf
+    automake
+  ];
+
+  # TODO: switch to autoreconfHook when updating beyond 5.3.0
+  # https://github.com/jemalloc/jemalloc/issues/2346
+  configureScript = "./autogen.sh";
+
+  configureFlags = [
+    "--with-version=${lib.versions.majorMinor finalAttrs.version}.0-0-g${finalAttrs.src.rev}"
+    "--with-lg-vaddr=${with stdenv.hostPlatform; toString (if isILP32 then 32 else parsed.cpu.bits)}"
+  ]
+  # see the comment on stripPrefix
+  ++ lib.optional stripPrefix "--with-jemalloc-prefix="
+  ++ lib.optional disableInitExecTls "--disable-initial-exec-tls"
+  # The upstream default is dependent on the builders' page size
+  # https://github.com/jemalloc/jemalloc/issues/467
+  # https://sources.debian.org/src/jemalloc/5.3.0-3/debian/rules/
+  ++ [
+    (
+      if (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isLoongArch64) then
+        "--with-lg-page=16"
+      else
+        "--with-lg-page=12"
+    )
+  ]
+  # See https://github.com/jemalloc/jemalloc/issues/1997
+  # Using a value of 48 should work on both emulated and native x86_64-darwin.
+  ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--with-lg-vaddr=48";
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-error=array-bounds";
+
+  # Tries to link test binaries binaries dynamically and fails
+  doCheck = !stdenv.hostPlatform.isStatic;
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    ! grep missing_version_try_git_fetch_tags $out/include/jemalloc/jemalloc.h
+  '';
+
+  # Parallel builds break reproducibility.
+  enableParallelBuilding = false;
+
+  meta = {
+    homepage = "https://jemalloc.net/";
+    description = "General purpose malloc(3) implementation";
+    longDescription = ''
+      malloc(3)-compatible memory allocator that emphasizes fragmentation
+      avoidance and scalable concurrency support.
+    '';
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ru/rust-jemalloc-sys/package.nix b/pkgs/by-name/ru/rust-jemalloc-sys/package.nix
new file mode 100644
index 000000000000..c29332b4b91b
--- /dev/null
+++ b/pkgs/by-name/ru/rust-jemalloc-sys/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  jemalloc,
+  writeText,
+
+  unprefixed ? false,
+}:
+
+let
+  # On some platforms the unprefixed feature will be ignored:
+  # https://github.com/tikv/jemallocator/blob/ab0676d77e81268cd09b059260c75b38dbef2d51/jemalloc-sys/src/env.rs
+  unprefixed' =
+    unprefixed
+    && !stdenv.hostPlatform.isMusl
+    && !stdenv.hostPlatform.isDarwin
+    && !stdenv.hostPlatform.isAndroid;
+
+in
+jemalloc.overrideAttrs (oldAttrs: {
+  configureFlags =
+    oldAttrs.configureFlags
+    ++ [
+      "--with-private-namespace=_rjem_"
+    ]
+    ++ lib.optionals (!unprefixed') [
+      "--with-jemalloc-prefix=_rjem_"
+    ];
+
+  setupHook = writeText "setup-hook.sh" ''
+    export JEMALLOC_OVERRIDE="@out@/lib/libjemalloc${stdenv.hostPlatform.extensions.library}"
+  '';
+})
diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
deleted file mode 100644
index 202195c152db..000000000000
--- a/pkgs/development/libraries/jemalloc/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  autogen,
-  autoconf,
-  automake,
-  # By default, jemalloc puts a je_ prefix onto all its symbols on OSX, which
-  # then stops downstream builds (mariadb in particular) from detecting it. This
-  # option should remove the prefix and give us a working jemalloc.
-  # Causes segfaults with some software (ex. rustc), but defaults to true for backward
-  # compatibility.
-  stripPrefix ? stdenv.hostPlatform.isDarwin,
-  disableInitExecTls ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "jemalloc";
-  version = "5.3.0-unstable-2025-09-12";
-
-  src = fetchFromGitHub {
-    owner = "facebook";
-    repo = "jemalloc";
-    rev = "c0889acb6c286c837530fdbeb96007b0dee8b776";
-    hash = "sha256-lBNgvUhuiRPgzr8JC4zSSCT2KpDBktBVX72zfvAEHvo=";
-  };
-
-  patches = [
-    # -O3 appears to introduce an unreproducibility where
-    # `rtree_read.constprop.0` shows up in some builds but
-    # not others, so we fall back to O2:
-    ./o3-to-o2.patch
-  ];
-
-  nativeBuildInputs = [
-    autogen
-    autoconf
-    automake
-  ];
-
-  # TODO: switch to autoreconfHook when updating beyond 5.3.0
-  # https://github.com/jemalloc/jemalloc/issues/2346
-  configureScript = "./autogen.sh";
-
-  configureFlags = [
-    "--with-version=${lib.versions.majorMinor finalAttrs.version}.0-0-g${finalAttrs.src.rev}"
-    "--with-lg-vaddr=${with stdenv.hostPlatform; toString (if isILP32 then 32 else parsed.cpu.bits)}"
-  ]
-  # see the comment on stripPrefix
-  ++ lib.optional stripPrefix "--with-jemalloc-prefix="
-  ++ lib.optional disableInitExecTls "--disable-initial-exec-tls"
-  # The upstream default is dependent on the builders' page size
-  # https://github.com/jemalloc/jemalloc/issues/467
-  # https://sources.debian.org/src/jemalloc/5.3.0-3/debian/rules/
-  ++ [
-    (
-      if (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isLoongArch64) then
-        "--with-lg-page=16"
-      else
-        "--with-lg-page=12"
-    )
-  ]
-  # See https://github.com/jemalloc/jemalloc/issues/1997
-  # Using a value of 48 should work on both emulated and native x86_64-darwin.
-  ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--with-lg-vaddr=48";
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-error=array-bounds";
-
-  # Tries to link test binaries binaries dynamically and fails
-  doCheck = !stdenv.hostPlatform.isStatic;
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    ! grep missing_version_try_git_fetch_tags $out/include/jemalloc/jemalloc.h
-  '';
-
-  # Parallel builds break reproducibility.
-  enableParallelBuilding = false;
-
-  meta = {
-    homepage = "https://jemalloc.net/";
-    description = "General purpose malloc(3) implementation";
-    longDescription = ''
-      malloc(3)-compatible memory allocator that emphasizes fragmentation
-      avoidance and scalable concurrency support.
-    '';
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/libraries/jemalloc/o3-to-o2.patch b/pkgs/development/libraries/jemalloc/o3-to-o2.patch
deleted file mode 100644
index 66a0310ad2de..000000000000
--- a/pkgs/development/libraries/jemalloc/o3-to-o2.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 1c9c5067..a0856b89 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -1372,8 +1372,8 @@ AC_SUBST([enable_debug])
- dnl Only optimize if not debugging.
- if test "x$enable_debug" = "x0" ; then
-   if test "x$GCC" = "xyes" ; then
--    JE_CFLAGS_ADD([-O3])
--    JE_CXXFLAGS_ADD([-O3])
-+    JE_CFLAGS_ADD([-O2])
-+    JE_CXXFLAGS_ADD([-O2])
-     JE_CFLAGS_ADD([-funroll-loops])
-   elif test "x$je_cv_msvc" = "xyes" ; then
-     JE_CFLAGS_ADD([-O2])
diff --git a/pkgs/development/libraries/jemalloc/rust.nix b/pkgs/development/libraries/jemalloc/rust.nix
deleted file mode 100644
index c29332b4b91b..000000000000
--- a/pkgs/development/libraries/jemalloc/rust.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  jemalloc,
-  writeText,
-
-  unprefixed ? false,
-}:
-
-let
-  # On some platforms the unprefixed feature will be ignored:
-  # https://github.com/tikv/jemallocator/blob/ab0676d77e81268cd09b059260c75b38dbef2d51/jemalloc-sys/src/env.rs
-  unprefixed' =
-    unprefixed
-    && !stdenv.hostPlatform.isMusl
-    && !stdenv.hostPlatform.isDarwin
-    && !stdenv.hostPlatform.isAndroid;
-
-in
-jemalloc.overrideAttrs (oldAttrs: {
-  configureFlags =
-    oldAttrs.configureFlags
-    ++ [
-      "--with-private-namespace=_rjem_"
-    ]
-    ++ lib.optionals (!unprefixed') [
-      "--with-jemalloc-prefix=_rjem_"
-    ];
-
-  setupHook = writeText "setup-hook.sh" ''
-    export JEMALLOC_OVERRIDE="@out@/lib/libjemalloc${stdenv.hostPlatform.extensions.library}"
-  '';
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01b338f2d263..89123821970c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7116,9 +7116,6 @@ with pkgs;
 
   itk = itk_5;
 
-  jemalloc = callPackage ../development/libraries/jemalloc { };
-
-  rust-jemalloc-sys = callPackage ../development/libraries/jemalloc/rust.nix { };
   rust-jemalloc-sys-unprefixed = rust-jemalloc-sys.override { unprefixed = true; };
 
   json2yaml = haskell.lib.compose.justStaticExecutables haskellPackages.json2yaml;
