From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv-linux: accept an independent Coreutils bootstrap seed
Date: Fri, 27 Nov 2026 07:29:52 +0000
Message-ID: <593998.patch.45e45639c2f8@nixpkgs.nixlore.dev>
In-Reply-To: <593998@nixpkgs.nixlore.dev>
References: <593998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593998/commits/45e45639c2f8d23d61b9149faaaeec7c9af46be7
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../linux/minimal-bootstrap/default.nix       | 56 ++++++++++++++-----
 pkgs/stdenv/linux/default.nix                 | 13 ++++-
 pkgs/stdenv/linux/stage0.nix                  |  9 ++-
 pkgs/top-level/all-packages.nix               | 41 +++++++++-----
 pkgs/top-level/config.nix                     | 14 +++++
 5 files changed, 103 insertions(+), 30 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index c377cf4d9273..40f654428b00 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -7,6 +7,20 @@
   checkMeta,
 }:
 
+let
+  seed = config.linuxBootstrapCoreutils.${buildPlatform.system} or null;
+  coreutilsProvider =
+    native:
+    if seed == null then
+      native
+    else
+      seed
+      // {
+        passthru = (seed.passthru or { }) // {
+          isFromMinBootstrap = true;
+        };
+      };
+in
 lib.makeScope
   # Prevent using top-level attrs to protect against introducing dependency on
   # non-bootstrap packages by mistake. Any top-level inputs must be explicitly
@@ -85,19 +99,23 @@ lib.makeScope
           gnutar = gnutar-latest;
         };
 
-        coreutils = callPackage ./coreutils { tinycc = tinycc-mes; };
+        coreutils = coreutilsProvider (callPackage ./coreutils { tinycc = tinycc-mes; });
 
-        coreutils-musl = callPackage ./coreutils/musl.nix {
-          bash = bash_2_05;
-          tinycc = tinycc-musl;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-musl;
-        };
-        coreutils-static = callPackage ./coreutils/static.nix {
-          gcc = gcc-latest;
-          gnumake = gnumake-musl;
-          gnutar = gnutar-latest;
-        };
+        coreutils-musl = coreutilsProvider (
+          callPackage ./coreutils/musl.nix {
+            bash = bash_2_05;
+            tinycc = tinycc-musl;
+            gnumake = gnumake-musl;
+            gnutar = gnutar-musl;
+          }
+        );
+        coreutils-static = coreutilsProvider (
+          callPackage ./coreutils/static.nix {
+            gcc = gcc-latest;
+            gnumake = gnumake-musl;
+            gnutar = gnutar-latest;
+          }
+        );
 
         diffutils = callPackage ./diffutils {
           bash = bash_2_05;
@@ -462,7 +480,12 @@ lib.makeScope
             echo ${binutils.tests.get-version}
             echo ${bison.tests.get-version}
             echo ${bzip2.tests.get-version}
-            echo ${coreutils-musl.tests.get-version}
+            ${
+              if seed == null then
+                "echo ${coreutils-musl.tests.get-version}"
+              else
+                "${seed}/bin/coreutils --version"
+            }
             echo ${diffutils.tests.get-version}
             echo ${findutils.tests.get-version}
             echo ${gawk.tests.get-version}
@@ -491,7 +514,12 @@ lib.makeScope
             echo ${binutils-static.tests.get-version}
             echo ${bzip2-static.tests.get-version}
             echo ${bzip2-static.tests.compress}
-            echo ${coreutils-static.tests.get-version}
+            ${
+              if seed == null then
+                "echo ${coreutils-static.tests.get-version}"
+              else
+                "${seed}/bin/coreutils --version"
+            }
             echo ${diffutils-static.tests.get-version}
             echo ${findutils-static.tests.get-version}
             echo ${gawk-static.tests.get-version}
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index f0d8ff0ea613..73644507588d 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -159,6 +159,14 @@ let
       ;
   };
 
+  coreutilsSeed = stage0.linuxBootstrapCoreutils or null;
+  isBootstrapCoreutils =
+    package:
+    if coreutilsSeed == null then
+      isBuiltByNixpkgsCompiler package
+    else
+      package.outPath == coreutilsSeed.outPath;
+
   # This function builds the various standard environments used during
   # the bootstrap.  In all stages, we build an stdenv and the package
   # set that can be built with that stdenv.
@@ -620,6 +628,7 @@ in
       name = "bootstrap-stage4";
 
       overrides = self: super: {
+        ${if coreutilsSeed != null then "coreutils" else null} = prevStage.coreutils;
         # Zlib has to be inherited and not rebuilt in this stage,
         # because gcc (since JAR support) already depends on zlib, and
         # then if we already have a zlib we want to use that for the
@@ -684,7 +693,7 @@ in
     assert isBuiltByNixpkgsCompiler prevStage.${localSystem.libc};
     assert isBuiltByNixpkgsCompiler prevStage.libc;
     assert isBuiltByNixpkgsCompiler prevStage.gcc-unwrapped;
-    assert isBuiltByNixpkgsCompiler prevStage.coreutils;
+    assert isBootstrapCoreutils prevStage.coreutils;
     assert isBuiltByNixpkgsCompiler prevStage.gnugrep;
     assert isBuiltByNixpkgsCompiler prevStage.patchelf;
     {
@@ -874,7 +883,7 @@ in
     assert isBuiltByNixpkgsCompiler prevStage.${localSystem.libc};
     assert isBuiltByNixpkgsCompiler prevStage.libc;
     assert isBuiltByNixpkgsCompiler prevStage.gcc-unwrapped;
-    assert isBuiltByNixpkgsCompiler prevStage.coreutils;
+    assert isBootstrapCoreutils prevStage.coreutils;
     assert isBuiltByNixpkgsCompiler prevStage.gnugrep;
     assert isBuiltByNixpkgsCompiler prevStage.patchelf;
     assert stage0.checkBootstrapPackages prevStage;
diff --git a/pkgs/stdenv/linux/stage0.nix b/pkgs/stdenv/linux/stage0.nix
index a9575ea9bb62..2c436f53bbf3 100644
--- a/pkgs/stdenv/linux/stage0.nix
+++ b/pkgs/stdenv/linux/stage0.nix
@@ -10,6 +10,7 @@ let
     "x86_64-linux"
   ];
   minbootSupported = builtins.elem localSystem.system minbootSupportedSystems;
+  seed = config.linuxBootstrapCoreutils.${localSystem.system} or null;
   checkVersion =
     topPackage: bootPackage:
     let
@@ -19,6 +20,9 @@ let
       "stdenv stage0: minimal-bootstrap.${bootPackage.pname} ${bootPackage.version} is newer than pkgs.${topPackage.pname} ${topPackage.version}"
       versionOk;
 in
+assert lib.assertMsg (
+  seed == null || minbootSupported
+) "linuxBootstrapCoreutils is supported only for x86_64-linux and i686-linux";
 if minbootSupported then
   let
     callPackage = lib.callPackageWith { inherit lib config; };
@@ -52,6 +56,7 @@ if minbootSupported then
   assert minimal-bootstrap.bash-static.passthru.isFromMinBootstrap or false; # sanity check
   {
     inherit minimal-bootstrap;
+    linuxBootstrapCoreutils = seed;
     isMinimalBootstrap = true;
 
     dummyStdenv = {
@@ -142,7 +147,9 @@ if minbootSupported then
       xz-static
     ];
     disallowedInFinalStdenv = lib.attrsets.catAttrs "out" (
-      builtins.filter (drv: lib.attrsets.isDerivation drv) (builtins.attrValues minimal-bootstrap)
+      builtins.filter (
+        drv: lib.attrsets.isDerivation drv && (seed == null || drv.outPath != seed.outPath)
+      ) (builtins.attrValues minimal-bootstrap)
     );
   }
 else
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aff3bab81ca..c3962303532b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -576,14 +576,18 @@ with pkgs;
           openssl = buildPackages.openssl.override {
             fetchurl = stdenv.fetchurlBoot;
             buildPackages = {
-              coreutils = buildPackages.coreutils.override {
-                fetchurl = stdenv.fetchurlBoot;
-                inherit perl;
-                xz = buildPackages.xz.override { fetchurl = stdenv.fetchurlBoot; };
-                gmpSupport = false;
-                aclSupport = false;
-                attrSupport = false;
-              };
+              coreutils =
+                if (config.linuxBootstrapCoreutils.${stdenv.buildPlatform.system} or null) != null then
+                  buildPackages.coreutils
+                else
+                  buildPackages.coreutils.override {
+                    fetchurl = stdenv.fetchurlBoot;
+                    inherit perl;
+                    xz = buildPackages.xz.override { fetchurl = stdenv.fetchurlBoot; };
+                    gmpSupport = false;
+                    aclSupport = false;
+                    attrSupport = false;
+                  };
               inherit perl;
             };
             inherit perl;
@@ -1748,11 +1752,22 @@ with pkgs;
   # bootstrapping. We cannot override it for `coreutils-full`, because that
   # pulls in openssl from the previous stage as well.
   # `coreutils-prefixed` does not use openssl, though, so it can be overridden.
-  coreutils-full = callPackage ../by-name/co/coreutils/package.nix { minimal = false; };
-  coreutils-prefixed = coreutils.override {
-    withPrefix = true;
-    singleBinary = false;
-  };
+  coreutils-full =
+    if (config.linuxBootstrapCoreutils.${stdenv.hostPlatform.system} or null) != null then
+      coreutils
+    else
+      callPackage ../by-name/co/coreutils/package.nix { minimal = false; };
+  coreutils-prefixed =
+    if (config.linuxBootstrapCoreutils.${stdenv.hostPlatform.system} or null) != null then
+      uutils-coreutils.override {
+        prefix = "g";
+        buildMulticallBinary = false;
+      }
+    else
+      coreutils.override {
+        withPrefix = true;
+        singleBinary = false;
+      };
 
   cron = isc-cron;
 
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4fc6dea92528..06c746ecd980 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -359,6 +359,20 @@ let
       '';
     };
 
+    linuxBootstrapCoreutils = mkMassRebuild {
+      type = types.attrsOf (types.addCheck types.package lib.isDerivation);
+      default = { };
+      description = ''
+        Map Linux bootstrap systems (x86_64-linux or i686-linux) to
+        independently built static uutils Coreutils packages. Each bin
+        directory must provide the utilities under their ordinary unprefixed
+        names. A seed must not depend on the package set using it.
+
+        This adds the supplied binary to the bootstrap trust base and retains
+        it as the Coreutils provider in the resulting package set.
+      '';
+    };
+
     replaceBootstrapFiles = mkMassRebuild {
       type = types.functionTo (types.attrsOf types.package);
       default = lib.id;
