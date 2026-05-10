From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv.mkDerivation: split out CMake/Meson flag handling
Date: Sun, 10 May 2026 00:39:48 +0000
Message-ID: <518539.patch.038cfd576db0@nixpkgs.nixlore.dev>
In-Reply-To: <518539@nixpkgs.nixlore.dev>
References: <518539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518539/commits/038cfd576db05f23704fcf8eb99c9af033dd978e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/lib/cmake.nix        | 60 -------------------------
 pkgs/build-support/lib/meson.nix        | 57 -----------------------
 pkgs/by-name/cm/cmake/package.nix       | 50 +++++++++++++++++++++
 pkgs/by-name/cm/cmake/setup-hook.sh     |  1 +
 pkgs/by-name/me/meson/package.nix       | 41 +++++++++++++++++
 pkgs/by-name/me/meson/setup-hook.sh     |  4 ++
 pkgs/stdenv/generic/make-derivation.nix | 14 +-----
 7 files changed, 98 insertions(+), 129 deletions(-)
 delete mode 100644 pkgs/build-support/lib/cmake.nix
 delete mode 100644 pkgs/build-support/lib/meson.nix

diff --git a/pkgs/build-support/lib/cmake.nix b/pkgs/build-support/lib/cmake.nix
deleted file mode 100644
index f495f3d1d6bf..000000000000
--- a/pkgs/build-support/lib/cmake.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ stdenv, lib }:
-
-let
-  inherit (lib)
-    findFirst
-    isString
-    optional
-    optionals
-    ;
-
-  cmakeFlags' = optionals (stdenv.hostPlatform != stdenv.buildPlatform) (
-    [
-      "-DCMAKE_SYSTEM_NAME=${
-        findFirst isString "Generic" (
-          # uname -s is CYGWIN_NT[...] on cygwin, but cmake expects CYGWIN
-          optional (stdenv.hostPlatform.isCygwin) "CYGWIN"
-          ++ optional (!stdenv.hostPlatform.isRedox) stdenv.hostPlatform.uname.system
-        )
-      }"
-    ]
-    ++ optionals (stdenv.hostPlatform.uname.processor != null) [
-      "-DCMAKE_SYSTEM_PROCESSOR=${stdenv.hostPlatform.uname.processor}"
-    ]
-    ++ optionals (stdenv.hostPlatform.uname.release != null) [
-      "-DCMAKE_SYSTEM_VERSION=${stdenv.hostPlatform.uname.release}"
-    ]
-    ++ optionals (stdenv.hostPlatform.isDarwin) [
-      "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
-    ]
-    ++ optionals (stdenv.buildPlatform.uname.system != null) [
-      "-DCMAKE_HOST_SYSTEM_NAME=${stdenv.buildPlatform.uname.system}"
-    ]
-    ++ optionals (stdenv.buildPlatform.uname.processor != null) [
-      "-DCMAKE_HOST_SYSTEM_PROCESSOR=${stdenv.buildPlatform.uname.processor}"
-    ]
-    ++ optionals (stdenv.buildPlatform.uname.release != null) [
-      "-DCMAKE_HOST_SYSTEM_VERSION=${stdenv.buildPlatform.uname.release}"
-    ]
-    ++ optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-      "-DCMAKE_CROSSCOMPILING_EMULATOR=env"
-    ]
-    ++ optionals (stdenv.hostPlatform.isNone) [
-      "-DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY"
-    ]
-    ++ optionals stdenv.hostPlatform.isStatic [
-      "-DCMAKE_LINK_SEARCH_START_STATIC=ON"
-    ]
-  );
-
-  makeCMakeFlags =
-    {
-      cmakeFlags ? [ ],
-      ...
-    }:
-    cmakeFlags ++ cmakeFlags';
-
-in
-{
-  inherit makeCMakeFlags;
-}
diff --git a/pkgs/build-support/lib/meson.nix b/pkgs/build-support/lib/meson.nix
deleted file mode 100644
index e6ae12392eec..000000000000
--- a/pkgs/build-support/lib/meson.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ stdenv, lib }:
-
-let
-  inherit (lib) boolToString optionals;
-
-  # See https://mesonbuild.com/Reference-tables.html#cpu-families
-  cpuFamily =
-    platform:
-    with platform;
-    if isAarch32 then
-      "arm"
-    else if isx86_32 then
-      "x86"
-    else if isPower64 then
-      "ppc64"
-    else if isPower then
-      "ppc"
-    else
-      platform.uname.processor;
-
-  crossFile = builtins.toFile "cross-file.conf" ''
-    [properties]
-    bindgen_clang_arguments = ['-target', '${stdenv.targetPlatform.config}']
-    needs_exe_wrapper = ${boolToString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)}
-
-    [host_machine]
-    system = '${stdenv.targetPlatform.parsed.kernel.name}'
-    cpu_family = '${cpuFamily stdenv.targetPlatform}'
-    cpu = '${stdenv.targetPlatform.parsed.cpu.name}'
-    endian = ${if stdenv.targetPlatform.isLittleEndian then "'little'" else "'big'"}
-
-    [binaries]
-    llvm-config = 'llvm-config-native'
-    rust = ['rustc', '-C', 'target-feature=${
-      if stdenv.targetPlatform.isStatic then "+" else "-"
-    }crt-static', '--target', '${stdenv.targetPlatform.rust.rustcTargetSpec}']
-    # Meson refuses to consider any CMake binary during cross compilation if it's
-    # not explicitly specified here, in the cross file.
-    # https://github.com/mesonbuild/meson/blob/0ed78cf6fa6d87c0738f67ae43525e661b50a8a2/mesonbuild/cmake/executor.py#L72
-    cmake = 'cmake'
-  '';
-
-  crossFlags = optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "--cross-file=${crossFile}"
-  ];
-
-  makeMesonFlags =
-    {
-      mesonFlags ? [ ],
-      ...
-    }:
-    crossFlags ++ mesonFlags;
-
-in
-{
-  inherit makeMesonFlags;
-}
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 3f099d56c7f9..9b1f37e005c3 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -39,6 +39,52 @@ let
   inherit (libsForQt5) qtbase wrapQtAppsHook;
   cursesUI = lib.elem "ncurses" uiToolkits;
   qt5UI = lib.elem "qt5" uiToolkits;
+
+  inherit (lib)
+    findFirst
+    isString
+    optional
+    optionals
+    ;
+
+  cmakeFlags' = optionals (stdenv.hostPlatform != stdenv.targetPlatform) (
+    [
+      "-DCMAKE_SYSTEM_NAME=${
+        findFirst isString "Generic" (
+          # uname -s is CYGWIN_NT[...] on cygwin, but cmake expects CYGWIN
+          optional (stdenv.targetPlatform.isCygwin) "CYGWIN"
+          ++ optional (!stdenv.targetPlatform.isRedox) stdenv.targetPlatform.uname.system
+        )
+      }"
+    ]
+    ++ optionals (stdenv.targetPlatform.uname.processor != null) [
+      "-DCMAKE_SYSTEM_PROCESSOR=${stdenv.targetPlatform.uname.processor}"
+    ]
+    ++ optionals (stdenv.targetPlatform.uname.release != null) [
+      "-DCMAKE_SYSTEM_VERSION=${stdenv.targetPlatform.uname.release}"
+    ]
+    ++ optionals (stdenv.targetPlatform.isDarwin) [
+      "-DCMAKE_OSX_ARCHITECTURES=${stdenv.targetPlatform.darwinArch}"
+    ]
+    ++ optionals (stdenv.hostPlatform.uname.system != null) [
+      "-DCMAKE_HOST_SYSTEM_NAME=${stdenv.hostPlatform.uname.system}"
+    ]
+    ++ optionals (stdenv.hostPlatform.uname.processor != null) [
+      "-DCMAKE_HOST_SYSTEM_PROCESSOR=${stdenv.hostPlatform.uname.processor}"
+    ]
+    ++ optionals (stdenv.hostPlatform.uname.release != null) [
+      "-DCMAKE_HOST_SYSTEM_VERSION=${stdenv.hostPlatform.uname.release}"
+    ]
+    ++ optionals (stdenv.hostPlatform.canExecute stdenv.targetPlatform) [
+      "-DCMAKE_CROSSCOMPILING_EMULATOR=env"
+    ]
+    ++ optionals (stdenv.targetPlatform.isNone) [
+      "-DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY"
+    ]
+    ++ optionals stdenv.targetPlatform.isStatic [
+      "-DCMAKE_LINK_SEARCH_START_STATIC=ON"
+    ]
+  );
 in
 # Accepts only "ncurses" and "qt5" as possible uiToolkits
 assert lib.subtractLists [ "ncurses" "qt5" ] uiToolkits == [ ];
@@ -187,6 +233,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false; # fails
 
+  env = {
+    crossCmakeFlags = lib.escapeShellArgs cmakeFlags';
+  };
+
   passthru.updateScript = gitUpdater {
     url = "https://gitlab.kitware.com/cmake/cmake.git";
     rev-prefix = "v";
diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 01302284eb4f..18d3d6636c5c 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -100,6 +100,7 @@ cmakeConfigurePhase() {
 
     local flagsArray=()
     concatTo flagsArray cmakeFlags cmakeFlagsArray
+    flagsArray+=(@crossCmakeFlags@)
 
     echoCmd 'cmake flags' "${flagsArray[@]}"
 
diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 4f48831753c4..d6d5b2cde900 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -14,6 +14,46 @@
   zlib,
 }:
 
+let
+  inherit (lib) boolToString optionalString;
+
+  # See https://mesonbuild.com/Reference-tables.html#cpu-families
+  cpuFamily =
+    platform:
+    if platform.isAarch32 then
+      "arm"
+    else if platform.isx86_32 then
+      "x86"
+    else if platform.isPower64 then
+      "ppc64"
+    else if platform.isPower then
+      "ppc"
+    else
+      platform.uname.processor;
+
+  crossFile = builtins.toFile "cross-file.conf" ''
+    [properties]
+    bindgen_clang_arguments = ['-target', '${stdenv.targetPlatform.config}']
+    needs_exe_wrapper = ${boolToString (!stdenv.hostPlatform.canExecute stdenv.targetPlatform)}
+
+    [host_machine]
+    system = '${stdenv.targetPlatform.parsed.kernel.name}'
+    cpu_family = '${cpuFamily stdenv.targetPlatform}'
+    cpu = '${stdenv.targetPlatform.parsed.cpu.name}'
+    endian = ${if stdenv.targetPlatform.isLittleEndian then "'little'" else "'big'"}
+
+    [binaries]
+    llvm-config = 'llvm-config-native'
+    rust = ['rustc', '-C', 'target-feature=${
+      if stdenv.targetPlatform.isStatic then "+" else "-"
+    }crt-static', '--target', '${stdenv.targetPlatform.rust.rustcTargetSpec}']
+    # Meson refuses to consider any CMake binary during cross compilation if it's
+    # not explicitly specified here, in the cross file.
+    # https://github.com/mesonbuild/meson/blob/0ed78cf6fa6d87c0738f67ae43525e661b50a8a2/mesonbuild/cmake/executor.py#L72
+    cmake = 'cmake'
+  '';
+in
+
 python3.pkgs.buildPythonApplication rec {
   pname = "meson";
   version = "1.10.2";
@@ -173,6 +213,7 @@ python3.pkgs.buildPythonApplication rec {
 
   setupHook = ./setup-hook.sh;
   env.hostPlatform = stdenv.targetPlatform.system;
+  env.crossFile = lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) crossFile;
 
   meta = {
     homepage = "https://mesonbuild.com";
diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
index a9feb15eedd3..4055817c4fcf 100644
--- a/pkgs/by-name/me/meson/setup-hook.sh
+++ b/pkgs/by-name/me/meson/setup-hook.sh
@@ -31,6 +31,10 @@ mesonConfigurePhase() {
         flagsArray+=("-Db_lundef=false")
     fi
 
+    if [[ "@crossFile@" ]]; then
+        flagsArray+=("--cross-file=@crossFile@")
+    fi
+
     concatTo flagsArray mesonFlags mesonFlagsArray
 
     echoCmd 'mesonConfigurePhase flags' "${flagsArray[@]}"
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index e6df0134b234..89ffda3a270b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -49,9 +49,6 @@ let
     seq
     ;
 
-  inherit (import ../../build-support/lib/cmake.nix { inherit lib stdenv; }) makeCMakeFlags;
-  inherit (import ../../build-support/lib/meson.nix { inherit lib stdenv; }) makeMesonFlags;
-
   /**
     This function creates a derivation, and returns it in the form of a [package attribute set](https://nix.dev/manual/nix/latest/glossary#package-attribute-set)
     that refers to the derivation's outputs.
@@ -301,8 +298,7 @@ let
   makeDerivationArgument =
 
     # `makeDerivationArgument` is responsible for the `mkDerivation` arguments that
-    # affect the actual derivation, excluding a few behaviors that are not
-    # essential, and specific to `mkDerivation`: `env`, `cmakeFlags`, `mesonFlags`.
+    # affect the actual derivation, excluding `env`.
     #
     # See also:
     #
@@ -830,7 +826,7 @@ let
     # produce derivations that use this stdenv and its shell.
     #
     # Internally, it delegates most of its behavior to `makeDerivationArgument`,
-    # except for the `env`, `cmakeFlags`, and `mesonFlags` attributes, as well
+    # except for the `env` attribute, as well
     # as the attributes `meta` and `passthru` that affect [package attributes],
     # and not the derivation itself.
     #
@@ -845,10 +841,6 @@ let
     # * [package attributes]: https://nixos.org/manual/nix/stable/glossary#package-attribute-set
     {
 
-      # Configure Phase
-      cmakeFlags ? [ ],
-      mesonFlags ? [ ],
-
       meta ? { },
       passthru ? { },
       pos ? # position used in error messages and for meta.position
@@ -893,8 +885,6 @@ let
         ]
         // {
           ${if __structuredAttrs then "env" else null} = checkedEnv;
-          cmakeFlags = makeCMakeFlags attrs;
-          mesonFlags = makeMesonFlags attrs;
         }
       );
 
