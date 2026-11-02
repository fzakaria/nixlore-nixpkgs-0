From: "TANIGUCHI Masaya" <ta2gch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ccl: 1.13 -> 1.14, add aarch64 support
Date: Mon, 02 Nov 2026 10:30:45 +0000
Message-ID: <582183.patch.962b9df048ee@nixpkgs.nixlore.dev>
In-Reply-To: <582183@nixpkgs.nixlore.dev>
References: <582183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582183/commits/962b9df048eea73d66110b8ea155079f186fb28d
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add native aarch64-linux and aarch64-darwin builds using the upstream
1.14 bootstrap archives. Pass the platform-specific FASL extension to
the ASDF package builder instead of assuming Linux x86-64.

Use native build inputs for m4 and Darwin's mig, and remove obsolete
Darwin x86 substitutions. Document the heap image and FASL format change.

https://github.com/Clozure/ccl/releases/tag/v1.14

Assisted-by: OpenAI Codex (GPT-6)
---
 doc/release-notes/rl-2611.section.md       |  3 +
 pkgs/development/compilers/ccl/default.nix | 67 +++++++++++-----------
 pkgs/top-level/all-packages.nix            | 14 +++--
 3 files changed, 45 insertions(+), 39 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ee4ff562face..138bc6ae2fc2 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -29,6 +29,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `ccl` has been updated from 1.13 to [1.14](https://github.com/Clozure/ccl/releases/tag/v1.14), adding native support for `aarch64-linux` and `aarch64-darwin`.
+  The heap image and FASL formats have changed on all platforms; existing FASL files must be recompiled.
+
 - `pmd` has been updated from 6 to 7. Its command-line interface now uses subcommands: use `pmd check`, `pmd cpd`, `pmd cpd-gui`, `pmd designer`, and `pmd ast-dump` in place of the former standalone commands. The `bgastviewer` and `designerold` tools have been removed. See the [PMD 7 migration guide](https://docs.pmd-code.org/latest/pmd_userdocs_migrating_to_pmd7.html) for other breaking changes.
 
 - `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
diff --git a/pkgs/development/compilers/ccl/default.nix b/pkgs/development/compilers/ccl/default.nix
index 665b7ebdbe32..387cbfb93924 100644
--- a/pkgs/development/compilers/ccl/default.nix
+++ b/pkgs/development/compilers/ccl/default.nix
@@ -14,23 +14,40 @@ let
     # TODO: there are also FreeBSD and Windows versions
     x86_64-linux = {
       arch = "linuxx86";
-      hash = "sha256-cAae50xvBoXfg+tiJM4i8+eRnheyM0dseE5EDWDia/E=";
+      hash = "sha256-lv/2fFO1bcZ6zAbpL/F3S3NAFWRlBmnJXnxj8SAKT10=";
       runtime = "lx86cl64";
       kernel = "linuxx8664";
+      faslExt = "lx64fsl";
     };
     i686-linux = {
       arch = "linuxx86";
       hash = x86_64-linux.hash;
       runtime = "lx86cl";
       kernel = "linuxx8632";
+      faslExt = "lx32fsl";
     };
     armv7l-linux = {
       arch = "linuxarm";
-      hash = "sha256-iyUMTDuHbyfEAxAAhjXANjh6HhpLkWG5+diXI6aFUUc=";
+      hash = "sha256-W9vbUwFHmcDmFZLU8/diJPcESqvPgU3ilNW+SrYRpN0=";
       runtime = "armcl";
       kernel = "linuxarm";
+      faslExt = "lafsl";
     };
     armv6l-linux = armv7l-linux;
+    aarch64-linux = {
+      arch = "linuxarm64";
+      hash = "sha256-dmxO9jcI6pFS9FZetZ2Jp5qz3a+FKmnA75FjP4n2EzI=";
+      runtime = "arm64cl";
+      kernel = "linuxarm64";
+      faslExt = "la64fsl";
+    };
+    aarch64-darwin = {
+      arch = "darwinarm64";
+      hash = "sha256-wm2HkFPGaRGC2nec7q23/U4tY9BKSmA8//Wi8SS+AhE=";
+      runtime = "darm64cl";
+      kernel = "darwinarm64";
+      faslExt = "da64fsl";
+    };
   };
   cfg =
     options.${stdenv.hostPlatform.system}
@@ -39,51 +56,29 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ccl";
-  version = "1.13";
+  version = "1.14";
 
   src = fetchurl {
     url = "https://github.com/Clozure/ccl/releases/download/v${finalAttrs.version}/ccl-${finalAttrs.version}-${cfg.arch}.tar.gz";
     hash = cfg.hash;
   };
 
-  buildInputs =
-    if stdenv.hostPlatform.isDarwin then
-      [
-        bootstrap_cmds
-        m4
-      ]
-    else
-      [
-        glibc
-        m4
-      ];
+  nativeBuildInputs = [ m4 ] ++ lib.optional stdenv.hostPlatform.isDarwin bootstrap_cmds;
+
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux glibc;
 
   env = {
     CCL_RUNTIME = cfg.runtime;
     CCL_KERNEL = cfg.kernel;
   };
 
-  postPatch =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        substituteInPlace lisp-kernel/${finalAttrs.env.CCL_KERNEL}/Makefile \
-          --replace "M4 = gm4"   "M4 = m4" \
-          --replace "dtrace"     "/usr/sbin/dtrace" \
-          --replace "/bin/rm"    "${coreutils}/bin/rm" \
-          --replace "/bin/echo"  "${coreutils}/bin/echo"
-
-        substituteInPlace lisp-kernel/m4macros.m4 \
-          --replace "/bin/pwd" "${coreutils}/bin/pwd"
-      ''
-    else
-      ''
-        substituteInPlace lisp-kernel/${finalAttrs.env.CCL_KERNEL}/Makefile \
-          --replace "/bin/rm"    "${coreutils}/bin/rm" \
-          --replace "/bin/echo"  "${coreutils}/bin/echo"
+  postPatch = ''
+    substituteInPlace lisp-kernel/${finalAttrs.env.CCL_KERNEL}/Makefile \
+      --replace-fail "/bin/rm" "${coreutils}/bin/rm"
 
-        substituteInPlace lisp-kernel/m4macros.m4 \
-          --replace "/bin/pwd" "${coreutils}/bin/pwd"
-      '';
+    substituteInPlace lisp-kernel/m4macros.m4 \
+      --replace-fail "/bin/pwd" "${coreutils}/bin/pwd"
+  '';
 
   buildPhase = ''
     make -C lisp-kernel/${finalAttrs.env.CCL_KERNEL} clean
@@ -104,6 +99,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "format" ];
 
+  passthru = {
+    inherit (cfg) faslExt;
+  };
+
   meta = {
     description = "Clozure Common Lisp";
     homepage = "https://ccl.clozure.com/";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f78f25b3775..f4f8d1e4b85f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6638,12 +6638,16 @@ with pkgs;
   };
 
   # Clozure Common Lisp
-  ccl = wrapLisp {
-    pkg = callPackage ../development/compilers/ccl {
-      inherit (buildPackages.darwin) bootstrap_cmds;
+  ccl =
+    let
+      pkg = callPackage ../development/compilers/ccl {
+        inherit (buildPackages.darwin) bootstrap_cmds;
+      };
+    in
+    wrapLisp {
+      inherit pkg;
+      inherit (pkg) faslExt;
     };
-    faslExt = "lx64fsl";
-  };
 
   # Clasp Common Lisp
   clasp-common-lisp = wrapLisp {
