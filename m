From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix nix-env eval in cross
Date: Thu, 04 Dec 2025 18:06:25 +0000
Message-ID: <467887.patch.d613d20a1303@nixpkgs.nixlore.dev>
In-Reply-To: <467887@nixpkgs.nixlore.dev>
References: <467887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467887/commits/d613d20a13034c5483d03c52b014ca2dca0f46bf
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix     |  8 ++++++--
 pkgs/by-name/ai/aircrack-ng/package.nix       |  2 +-
 pkgs/by-name/am/amazon-ssm-agent/package.nix  |  4 ++--
 pkgs/by-name/ar/argo-workflows/package.nix    |  2 +-
 pkgs/by-name/hy/hydra/package.nix             |  2 +-
 pkgs/by-name/li/libcosmicAppHook/package.nix  |  6 ++++--
 pkgs/by-name/ni/nix-serve/package.nix         |  3 +--
 pkgs/development/compilers/fpc/binary.nix     |  2 +-
 .../compilers/llvm/common/default.nix         |  3 ++-
 .../haskell-modules/configuration-common.nix  |  2 +-
 pkgs/servers/sql/postgresql/generic.nix       |  2 +-
 pkgs/stdenv/native/default.nix                |  4 ++++
 pkgs/test/stdenv/default.nix                  | 11 +++++-----
 pkgs/test/stdenv/patch-shebangs.nix           | 20 +++++++++++--------
 .../nix/modular/doc/manual/package.nix        |  2 +-
 pkgs/top-level/all-packages.nix               |  8 ++++++--
 pkgs/top-level/darwin-packages.nix            |  9 ++++++---
 17 files changed, 56 insertions(+), 34 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index f5f6d7a98be5..fe23d342a014 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -125,8 +125,12 @@ let
   libc_bin = optionalString (libc != null) (getBin libc);
   libc_dev = optionalString (libc != null) (getDev libc);
   libc_lib = optionalString (libc != null) (getLib libc);
-  cc_solib = getLib cc + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
-  cc_bin = getBin cc + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
+  cc_solib =
+    optionalString (!nativeTools) (getLib cc)
+    + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
+  cc_bin =
+    optionalString (!nativeTools) (getBin cc)
+    + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
 
   # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
   coreutils_bin = optionalString (!nativeTools) (getBin coreutils);
diff --git a/pkgs/by-name/ai/aircrack-ng/package.nix b/pkgs/by-name/ai/aircrack-ng/package.nix
index da9e31f3d1c1..239c35c590cd 100644
--- a/pkgs/by-name/ai/aircrack-ng/package.nix
+++ b/pkgs/by-name/ai/aircrack-ng/package.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
       ethtool
       pciutils
     ]
-    ++ lib.optional (stdenv.hostPlatform.isCygwin && stdenv.hostPlatform.isClang) libiconv
+    ++ lib.optional (stdenv.hostPlatform.isCygwin && stdenv.cc.isClang) libiconv
     ++ lib.optional enableAirolib sqlite
     ++ lib.optional enableRegex pcre2
     ++ lib.optional useAirpcap airpcap-sdk;
diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index 2bcdd3b50dc1..ff6861a29cdc 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -6,7 +6,7 @@
   darwin,
   fetchFromGitHub,
   coreutils,
-  net-tools,
+  unixtools,
   util-linux,
   stdenv,
   dmidecode,
@@ -90,7 +90,7 @@ buildGoModule rec {
 
     substituteInPlace agent/platform/platform_unix.go \
       --replace-fail "/usr/bin/uname" "${coreutils}/bin/uname" \
-      --replace-fail '"/bin", "hostname"' '"${net-tools}/bin/hostname"' \
+      --replace-fail '"/bin", "hostname"' '"${unixtools.hostname}/bin/hostname"' \
       --replace-fail '"lsb_release"' '"${fake-lsb-release}/bin/lsb_release"'
 
     substituteInPlace agent/session/shell/shell_unix.go \
diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
index 34961c75eb1b..ccec9fd24637 100644
--- a/pkgs/by-name/ar/argo-workflows/package.nix
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -46,7 +46,7 @@ buildGoModule rec {
         if (stdenv.buildPlatform == stdenv.hostPlatform) then
           "$out/bin/argo"
         else
-          "${pkgsBuildBuild.argo}/bin/argo"
+          "${pkgsBuildBuild.argo-workflows}/bin/argo"
       } completion $shell > argo.$shell
       installShellCompletion argo.$shell
     done
diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index a8e40efcdf39..4dab94d9e0b5 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -123,7 +123,7 @@ let
         UUID4Tiny
         XMLSimple
         YAML
-        (nix.libs.nix-perl-bindings or nix.perl-bindings)
+        (nix.libs.nix-perl-bindings or nix.perl-bindings or null)
         git
       ];
   };
diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
index 150bfd679762..f6eca00a1e0a 100644
--- a/pkgs/by-name/li/libcosmicAppHook/package.nix
+++ b/pkgs/by-name/li/libcosmicAppHook/package.nix
@@ -11,6 +11,8 @@
   makeBinaryWrapper,
   pkg-config,
   targetPackages,
+  cosmic-icons,
+  cosmic-settings,
   libGL,
   libxkbcommon,
   xorg,
@@ -49,11 +51,11 @@ makeSetupHook {
       let
         fallbackThemes = runCommand "cosmic-fallback-themes" { } ''
           mkdir -p $out/share
-          ln -s ${targetPackages.cosmic-settings}/share/cosmic $out/share/cosmic
+          ln -s ${targetPackages.cosmic-settings or cosmic-settings}/share/cosmic $out/share/cosmic
         '';
       in
       lib.makeSearchPath "share" (
-        lib.optionals includeSettings [ fallbackThemes ] ++ [ targetPackages.cosmic-icons ]
+        lib.optionals includeSettings [ fallbackThemes ] ++ [ targetPackages.cosmic-icons or cosmic-icons ]
       );
     # Temporarily using RUSTFLAGS: https://github.com/NixOS/nixpkgs/issues/464392
     # See ./libcosmic-app-hook.sh
diff --git a/pkgs/by-name/ni/nix-serve/package.nix b/pkgs/by-name/ni/nix-serve/package.nix
index 0f7d81484843..4c6aa006f3ba 100644
--- a/pkgs/by-name/ni/nix-serve/package.nix
+++ b/pkgs/by-name/ni/nix-serve/package.nix
@@ -12,7 +12,6 @@
 let
   rev = "a7e046db4b29d422fc9aac60ea6b82b31399951a";
   sha256 = "sha256-6ZQ0OLijq6UtOtUqRdFC19+helhU0Av6MvGCZf6XmcQ=";
-  inherit (nix.libs) nix-perl-bindings;
 in
 
 stdenv.mkDerivation {
@@ -37,7 +36,7 @@ stdenv.mkDerivation {
         p.DBDSQLite
         p.Plack
         p.Starman
-        nix-perl-bindings
+        nix.libs.nix-perl-bindings or null
       ])
     }/bin/starman $out/bin/nix-serve \
       --prefix PATH : "${
diff --git a/pkgs/development/compilers/fpc/binary.nix b/pkgs/development/compilers/fpc/binary.nix
index 488931f4d4f4..76b18db2a6c3 100644
--- a/pkgs/development/compilers/fpc/binary.nix
+++ b/pkgs/development/compilers/fpc/binary.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     else if stdenv.hostPlatform.isDarwin then
       ./binary-builder-darwin.sh
     else
-      throw "Not supported on ${stdenv.hostPlatform}.";
+      throw "Not supported on ${stdenv.hostPlatform.system}.";
 
   meta = {
     description = "Free Pascal Compiler from a binary distribution";
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 806cf214b4ea..2a88fecc0b6e 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -3,6 +3,7 @@
   targetPackages,
   lib,
   stdenv,
+  preLibcHeaders,
   fetchFromGitHub,
   overrideCC,
   wrapCCWith,
@@ -278,7 +279,7 @@ makeScopeWithSplicing' {
 
       bintoolsNoLibc = wrapBintoolsWith {
         bintools = self.bintools-unwrapped;
-        libc = targetPackages.preLibcHeaders;
+        libc = targetPackages.preLibcHeaders or preLibcHeaders;
       };
 
       bintools = wrapBintoolsWith {
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bd8a604c809e..5ecf60043856 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -668,7 +668,7 @@ with haskellLib;
       # the path to the (host) tools at build time from PATH,
       # so we instruct it to check at runtime.
       enableCabalFlag "allow-relative-paths" (
-        super.nix-paths {
+        super.nix-paths.override {
           nix-build = null;
           nix-env = null;
           nix-hash = null;
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 5cc4f21ea8db..73f4e5b35e24 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -572,7 +572,7 @@ let
 
           psqlSchema = lib.versions.major version;
 
-          withJIT = this.withPackages (_: [ this.jit ]);
+          withJIT = if jitSupport then this.withPackages (_: [ this.jit ]) else null;
           withoutJIT = this;
 
           pkgs =
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 7d0381698465..a4b2ca42b780 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -178,12 +178,16 @@ in
           name = "cc-native";
           nativeTools = true;
           nativeLibc = true;
+          expand-response-params = "";
           inherit lib nativePrefix;
+          runtimeShell = shell;
           bintools = import ../../build-support/bintools-wrapper {
             name = "bintools";
             inherit lib stdenvNoCC nativePrefix;
             nativeTools = true;
             nativeLibc = true;
+            expand-response-params = "";
+            runtimeShell = shell;
           };
           inherit stdenvNoCC;
         };
diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index cf09258d6fbc..3032b5d13b2b 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -10,12 +10,12 @@
 
 let
   # early enough not to rebuild gcc but late enough to have patchelf
-  earlyPkgs = stdenv.__bootPackages.stdenv.__bootPackages;
+  earlyPkgs = stdenv.__bootPackages.stdenv.__bootPackages or pkgs;
   earlierPkgs =
-    stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages;
+    stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages
+      or earlyPkgs;
   # use a early stdenv so when hacking on stdenv this test can be run quickly
-  bootStdenv =
-    stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv;
+  bootStdenv = earlyPkgs.stdenv.__bootPackages.stdenv.__bootPackages.stdenv or earlyPkgs.stdenv;
   pkgsStructured = import pkgs.path {
     config = {
       structuredAttrsByDefault = true;
@@ -23,7 +23,8 @@ let
     inherit (stdenv.hostPlatform) system;
   };
   bootStdenvStructuredAttrsByDefault =
-    pkgsStructured.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv;
+    pkgsStructured.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv
+      or pkgsStructured.stdenv;
 
   runCommand = earlierPkgs.runCommand;
 
diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
index 653058dca130..33d84dab9875 100644
--- a/pkgs/test/stdenv/patch-shebangs.nix
+++ b/pkgs/test/stdenv/patch-shebangs.nix
@@ -10,6 +10,10 @@
 # strictDeps has to be disabled because the shell isn't in buildInputs
 
 let
+  earlyBash =
+    stdenv.__bootPackages.stdenv.__bootPackages.bashNonInteractive or pkgs.bashNonInteractive;
+  earlyCoreutils = stdenv.__bootPackages.stdenv.__bootPackages.coreutils or pkgs.coreutils;
+
   tests = {
     bad-shebang = stdenv.mkDerivation {
       name = "bad-shebang";
@@ -110,9 +114,9 @@ let
       (derivation {
         name = "read-only-script";
         system = stdenv.buildPlatform.system;
-        builder = "${stdenv.__bootPackages.stdenv.__bootPackages.bashNonInteractive}/bin/bash";
+        builder = "${earlyBash}/bin/bash";
         initialPath = [
-          stdenv.__bootPackages.stdenv.__bootPackages.coreutils
+          earlyCoreutils
         ];
         strictDeps = false;
         args = [
@@ -138,9 +142,9 @@ let
       (derivation {
         name = "preserves-read-only";
         system = stdenv.buildPlatform.system;
-        builder = "${stdenv.__bootPackages.stdenv.__bootPackages.bashNonInteractive}/bin/bash";
+        builder = "${earlyBash}/bin/bash";
         initialPath = [
-          stdenv.__bootPackages.stdenv.__bootPackages.coreutils
+          earlyCoreutils
         ];
         strictDeps = false;
         args = [
@@ -173,9 +177,9 @@ let
       (derivation {
         name = "preserves-timestamp";
         system = stdenv.buildPlatform.system;
-        builder = "${stdenv.__bootPackages.stdenv.__bootPackages.bashNonInteractive}/bin/bash";
+        builder = "${earlyBash}/bin/bash";
         initialPath = [
-          stdenv.__bootPackages.stdenv.__bootPackages.coreutils
+          earlyCoreutils
         ];
         strictDeps = false;
         args = [
@@ -209,9 +213,9 @@ let
       (derivation {
         name = "preserves-binary-data";
         system = stdenv.buildPlatform.system;
-        builder = "${stdenv.__bootPackages.stdenv.__bootPackages.bashNonInteractive}/bin/bash";
+        builder = "${earlyBash}/bin/bash";
         initialPath = [
-          stdenv.__bootPackages.stdenv.__bootPackages.coreutils
+          earlyCoreutils
         ];
         strictDeps = false;
         args = [
diff --git a/pkgs/tools/package-management/nix/modular/doc/manual/package.nix b/pkgs/tools/package-management/nix/modular/doc/manual/package.nix
index b6f58434bd8b..bcff30eb4c6d 100644
--- a/pkgs/tools/package-management/nix/modular/doc/manual/package.nix
+++ b/pkgs/tools/package-management/nix/modular/doc/manual/package.nix
@@ -41,7 +41,7 @@ mkMesonDerivation (finalAttrs: {
     python3
     rsync
   ]
-  ++ lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.33") [
+  ++ lib.optionals (lib.versionAtLeast (lib.versions.majorMinor version) "2.33") [
     json-schema-for-humans
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb80334a36b6..3f595bd2ed5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10026,7 +10026,9 @@ with pkgs;
   );
 
   net-tools =
-    if stdenv.hostPlatform.isLinux then
+    # some platforms refer back to this from unixtools, so this is needed to
+    # break the cycle
+    if stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isCygwin then
       callPackage ../os-specific/linux/net-tools { }
     else
       unixtools.net-tools;
@@ -10050,7 +10052,9 @@ with pkgs;
   # pam_bioapi ( see http://www.thinkwiki.org/wiki/How_to_enable_the_fingerprint_reader )
 
   procps =
-    if stdenv.hostPlatform.isLinux then
+    # some platforms refer back to this from unixtools, so this is needed to
+    # break the cycle
+    if stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isCygwin then
       callPackage ../os-specific/linux/procps-ng { }
     else
       unixtools.procps;
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 3bf0437b183f..9a87aa6555ba 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -3,6 +3,9 @@
   buildPackages,
   pkgs,
   targetPackages,
+  libc,
+  preLibcHeaders,
+  darwin,
   generateSplicesForMkScope,
   makeScopeWithSplicing',
   stdenv,
@@ -53,7 +56,7 @@ makeScopeWithSplicing' {
         };
 
         binutils = pkgs.wrapBintoolsWith {
-          inherit (targetPackages) libc;
+          libc = targetPackages.libc or libc;
           bintools = self.binutils-unwrapped;
         };
 
@@ -84,7 +87,7 @@ makeScopeWithSplicing' {
         };
 
         binutilsNoLibc = pkgs.wrapBintoolsWith {
-          libc = targetPackages.preLibcHeaders;
+          libc = targetPackages.preLibcHeaders or preLibcHeaders;
           bintools = self.binutils-unwrapped;
         };
 
@@ -110,7 +113,7 @@ makeScopeWithSplicing' {
 
         iosSdkPkgs = callPackage ../os-specific/darwin/xcode/sdk-pkgs.nix {
           buildIosSdk = buildPackages.darwin.iosSdkPkgs.sdk;
-          targetIosSdkPkgs = targetPackages.darwin.iosSdkPkgs;
+          targetIosSdkPkgs = (targetPackages.darwin or darwin).iosSdkPkgs;
           inherit (pkgs.llvmPackages) clang-unwrapped;
         };
 
