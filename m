From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wild: make wrapped default, add wild-unwrapped
Date: Tue, 11 Nov 2025 05:37:31 +0000
Message-ID: <460568.patch.f7f415d0995c@nixpkgs.nixlore.dev>
In-Reply-To: <460568@nixpkgs.nixlore.dev>
References: <460568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460568/commits/f7f415d0995c3ef70ccc7cd2be28cf61bcffe615
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/wi/wild-unwrapped/adapterTest.nix | 151 ++++++++++++++++++
 pkgs/by-name/wi/wild-unwrapped/package.nix    |  60 +++++++
 pkgs/by-name/wi/wild/adapterTest.nix          | 151 ------------------
 pkgs/by-name/wi/wild/package.nix              |  60 -------
 pkgs/stdenv/adapters.nix                      |   2 +-
 pkgs/top-level/all-packages.nix               |  12 +-
 6 files changed, 218 insertions(+), 218 deletions(-)
 create mode 100644 pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
 create mode 100644 pkgs/by-name/wi/wild-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/wi/wild/adapterTest.nix
 delete mode 100644 pkgs/by-name/wi/wild/package.nix

diff --git a/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix b/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
new file mode 100644
index 000000000000..aaa578b97857
--- /dev/null
+++ b/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  stdenv,
+  gccStdenv,
+  clangStdenv,
+  buildPackages,
+  runCommandCC,
+  makeBinaryWrapper,
+  gcc,
+  wild-unwrapped,
+  binutils-unwrapped-all-targets,
+  clang,
+  lld,
+  clang-tools,
+  useWildLinker,
+  hello,
+}:
+let
+  # These wrappers are REQUIRED for the Wild test suite to pass
+  #
+  # Write a wrapper for GCC that passes -B to *unwrapped* binutils.
+  # This ensures that if -fuse-ld=bfd is used, gcc picks up unwrapped ld.bfd
+  # instead of the hardcoded wrapper search directory.
+  # We pass it last because apparently gcc likes picking ld from the *first* -B,
+  # which we want our wild target directory to be if passed.
+  gccWrapper = stdenv.mkDerivation {
+    inherit (gcc) name;
+    dontUnpack = true;
+    dontConfigure = true;
+    dontInstall = true;
+
+    buildInputs = [ makeBinaryWrapper ];
+    buildPhase = ''
+      runHook preBuild
+
+      makeWrapper ${lib.getExe gcc} $out/bin/gcc \
+        --append-flag -B${binutils-unwrapped-all-targets}/bin
+
+      runHook postBuild
+    '';
+
+  };
+
+  gppWrapper = stdenv.mkDerivation {
+    dontUnpack = true;
+    dontConfigure = true;
+    dontInstall = true;
+
+    name = "g++-wrapped";
+    buildInputs = [ makeBinaryWrapper ];
+    buildPhase = ''
+      runHook preBuild
+
+      makeWrapper ${lib.getExe' gcc "g++"} $out/bin/g++ \
+        --append-flag -B${binutils-unwrapped-all-targets}/bin
+
+      runHook postBuild
+    '';
+  };
+
+  # Test helper that takes in a binary and checks that it runs
+  # and was built with Wild
+  helloTest =
+    name: helloWild:
+    let
+      command = "$READELF -p .comment ${lib.getExe helloWild}";
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    runCommandCC "wild-${name}-test" { passthru = { inherit helloWild; }; } ''
+      echo "Testing running the 'hello' binary which should be linked with 'wild'" >&2
+      ${emulator} ${lib.getExe helloWild}
+
+      echo "Checking for wild in the '.comment' section" >&2
+      if output=$(${command} 2>&1); then
+        if grep -Fw -- "Wild" - <<< "$output"; then
+          touch $out
+        else
+          echo "No mention of 'wild' detected in the '.comment' section" >&2
+          echo "The command was:" >&2
+          echo "${command}" >&2
+          echo "The output was:" >&2
+          echo "$output" >&2
+          exit 1
+        fi
+      else
+        echo -n "${command}" >&2
+        echo " returned a non-zero exit code." >&2
+        echo "$output" >&2
+        exit 1
+      fi
+    '';
+in
+{
+  testWild = wild-unwrapped.overrideAttrs {
+    pname = "wild-tests";
+    doCheck = true;
+    doInstallCheck = false;
+    dontBuild = true;
+    buildType = "debug";
+
+    checkInputs = [
+      stdenv.cc.libc.out
+      stdenv.cc.libc.static
+    ];
+
+    # https://github.com/davidlattimore/wild/discussions/832#discussioncomment-14482948
+    checkFlags = lib.optionals stdenv.hostPlatform.isAarch64 [
+      "--skip=integration_test::program_name_71___unresolved_symbols_object_c__"
+    ];
+
+    # wild's tests compare the outputs of several different linkers. nixpkgs's
+    # patching and wrappers change the output behavior, so we must make sure
+    # that their behavior is compatible.
+    #
+    # Does not work if they are put in nativeCheckInputs or checkInputs
+    preCheck = ''
+      export LD_LIBRARY_PATH=${
+        lib.makeLibraryPath [
+          stdenv.cc.cc.lib
+        ]
+      }:$LD_LIBRARY_PATH
+
+      export PATH=${
+        lib.makeBinPath [
+          binutils-unwrapped-all-targets
+          clang
+          gccWrapper
+          gppWrapper
+          lld
+          clang-tools
+        ]
+      }:$PATH
+    '';
+
+    installPhase = "touch $out";
+  };
+
+  # Test that the adapter works with a gcc stdenv
+  adapterGcc = helloTest "adapter-gcc" (
+    hello.override (_: {
+      stdenv = useWildLinker gccStdenv;
+    })
+  );
+
+  # Test the adapter works with a clang stdenv
+  adapter-llvm = helloTest "adapter-llvm" (
+    hello.override (_: {
+      stdenv = useWildLinker clangStdenv;
+    })
+  );
+}
diff --git a/pkgs/by-name/wi/wild-unwrapped/package.nix b/pkgs/by-name/wi/wild-unwrapped/package.nix
new file mode 100644
index 000000000000..312917e35780
--- /dev/null
+++ b/pkgs/by-name/wi/wild-unwrapped/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  callPackage,
+  versionCheckHook,
+  rustPlatform,
+  pkg-config,
+  zstd,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wild-unwrapped";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "davidlattimore";
+    repo = "wild";
+    tag = finalAttrs.version;
+    hash = "sha256-x0IZuWjj0LRMj4pu2FVaD8SENm/UVtE1e4rl0EOZZZM=";
+  };
+
+  cargoHash = "sha256-5s0qS8y0+EH+R1tgN2W5/+t+GdjbQdRVLlcA2KjpHsE=";
+
+  cargoBuildFlags = [ "-p wild-linker" ];
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    zstd
+  ];
+
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
+
+  doCheck = false; # Tests are ran in passthru tests
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests = callPackage ./adapterTest.nix { wild-unwrapped = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Very fast linker for Linux";
+    homepage = "https://github.com/davidlattimore/wild";
+    changelog = "https://github.com/davidlattimore/wild/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = [
+      lib.licenses.asl20 # or
+      lib.licenses.mit
+    ];
+    mainProgram = "wild";
+    maintainers = with lib.maintainers; [ RossSmyth ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/wi/wild/adapterTest.nix b/pkgs/by-name/wi/wild/adapterTest.nix
deleted file mode 100644
index 44f80e2634e9..000000000000
--- a/pkgs/by-name/wi/wild/adapterTest.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{
-  lib,
-  stdenv,
-  gccStdenv,
-  clangStdenv,
-  buildPackages,
-  runCommandCC,
-  makeBinaryWrapper,
-  gcc,
-  wild,
-  binutils-unwrapped-all-targets,
-  clang,
-  lld,
-  clang-tools,
-  useWildLinker,
-  hello,
-}:
-let
-  # These wrappers are REQUIRED for the Wild test suite to pass
-  #
-  # Write a wrapper for GCC that passes -B to *unwrapped* binutils.
-  # This ensures that if -fuse-ld=bfd is used, gcc picks up unwrapped ld.bfd
-  # instead of the hardcoded wrapper search directory.
-  # We pass it last because apparently gcc likes picking ld from the *first* -B,
-  # which we want our wild target directory to be if passed.
-  gccWrapper = stdenv.mkDerivation {
-    inherit (gcc) name;
-    dontUnpack = true;
-    dontConfigure = true;
-    dontInstall = true;
-
-    buildInputs = [ makeBinaryWrapper ];
-    buildPhase = ''
-      runHook preBuild
-
-      makeWrapper ${lib.getExe gcc} $out/bin/gcc \
-        --append-flag -B${binutils-unwrapped-all-targets}/bin
-
-      runHook postBuild
-    '';
-
-  };
-
-  gppWrapper = stdenv.mkDerivation {
-    dontUnpack = true;
-    dontConfigure = true;
-    dontInstall = true;
-
-    name = "g++-wrapped";
-    buildInputs = [ makeBinaryWrapper ];
-    buildPhase = ''
-      runHook preBuild
-
-      makeWrapper ${lib.getExe' gcc "g++"} $out/bin/g++ \
-        --append-flag -B${binutils-unwrapped-all-targets}/bin
-
-      runHook postBuild
-    '';
-  };
-
-  # Test helper that takes in a binary and checks that it runs
-  # and was built with Wild
-  helloTest =
-    name: helloWild:
-    let
-      command = "$READELF -p .comment ${lib.getExe helloWild}";
-      emulator = stdenv.hostPlatform.emulator buildPackages;
-    in
-    runCommandCC "wild-${name}-test" { passthru = { inherit helloWild; }; } ''
-      echo "Testing running the 'hello' binary which should be linked with 'wild'" >&2
-      ${emulator} ${lib.getExe helloWild}
-
-      echo "Checking for wild in the '.comment' section" >&2
-      if output=$(${command} 2>&1); then
-        if grep -Fw -- "Wild" - <<< "$output"; then
-          touch $out
-        else
-          echo "No mention of 'wild' detected in the '.comment' section" >&2
-          echo "The command was:" >&2
-          echo "${command}" >&2
-          echo "The output was:" >&2
-          echo "$output" >&2
-          exit 1
-        fi
-      else
-        echo -n "${command}" >&2
-        echo " returned a non-zero exit code." >&2
-        echo "$output" >&2
-        exit 1
-      fi
-    '';
-in
-{
-  testWild = wild.overrideAttrs {
-    pname = "wild-tests";
-    doCheck = true;
-    doInstallCheck = false;
-    dontBuild = true;
-    buildType = "debug";
-
-    checkInputs = [
-      stdenv.cc.libc.out
-      stdenv.cc.libc.static
-    ];
-
-    # https://github.com/davidlattimore/wild/discussions/832#discussioncomment-14482948
-    checkFlags = lib.optionals stdenv.hostPlatform.isAarch64 [
-      "--skip=integration_test::program_name_71___unresolved_symbols_object_c__"
-    ];
-
-    # wild's tests compare the outputs of several different linkers. nixpkgs's
-    # patching and wrappers change the output behavior, so we must make sure
-    # that their behavior is compatible.
-    #
-    # Does not work if they are put in nativeCheckInputs or checkInputs
-    preCheck = ''
-      export LD_LIBRARY_PATH=${
-        lib.makeLibraryPath [
-          stdenv.cc.cc.lib
-        ]
-      }:$LD_LIBRARY_PATH
-
-      export PATH=${
-        lib.makeBinPath [
-          binutils-unwrapped-all-targets
-          clang
-          gccWrapper
-          gppWrapper
-          lld
-          clang-tools
-        ]
-      }:$PATH
-    '';
-
-    installPhase = "touch $out";
-  };
-
-  # Test that the adapter works with a gcc stdenv
-  adapterGcc = helloTest "adapter-gcc" (
-    hello.override (_: {
-      stdenv = useWildLinker gccStdenv;
-    })
-  );
-
-  # Test the adapter works with a clang stdenv
-  adapter-llvm = helloTest "adapter-llvm" (
-    hello.override (_: {
-      stdenv = useWildLinker clangStdenv;
-    })
-  );
-}
diff --git a/pkgs/by-name/wi/wild/package.nix b/pkgs/by-name/wi/wild/package.nix
deleted file mode 100644
index 544a56eebabf..000000000000
--- a/pkgs/by-name/wi/wild/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  callPackage,
-  versionCheckHook,
-  rustPlatform,
-  pkg-config,
-  zstd,
-  nix-update-script,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "wild";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "davidlattimore";
-    repo = "wild";
-    tag = finalAttrs.version;
-    hash = "sha256-x0IZuWjj0LRMj4pu2FVaD8SENm/UVtE1e4rl0EOZZZM=";
-  };
-
-  cargoHash = "sha256-5s0qS8y0+EH+R1tgN2W5/+t+GdjbQdRVLlcA2KjpHsE=";
-
-  cargoBuildFlags = [ "-p wild-linker" ];
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    pkg-config
-  ];
-  buildInputs = [
-    zstd
-  ];
-
-  env.ZSTD_SYS_USE_PKG_CONFIG = true;
-
-  doCheck = false; # Tests are ran in passthru tests
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-
-  passthru = {
-    updateScript = nix-update-script { };
-
-    tests = callPackage ./adapterTest.nix { wild = finalAttrs.finalPackage; };
-  };
-
-  meta = {
-    description = "Very fast linker for Linux";
-    homepage = "https://github.com/davidlattimore/wild";
-    changelog = "https://github.com/davidlattimore/wild/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = [
-      lib.licenses.asl20 # or
-      lib.licenses.mit
-    ];
-    mainProgram = "wild";
-    maintainers = with lib.maintainers; [ RossSmyth ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index d7360aa3360f..5878cbb81a5a 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -345,7 +345,7 @@ rec {
         cc = prev.cc.override {
           bintools = prev.cc.bintools.override {
             extraBuildCommands = ''
-              ln -fs ${pkgs.buildPackages.wild-wrapped}/bin/* "$out/bin"
+              ln -fs ${pkgs.buildPackages.wild}/bin/* "$out/bin"
             '';
           };
         };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aee55e644d31..0e96fd55969b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6805,17 +6805,17 @@ with pkgs;
 
   vcpkg-tool-unwrapped = vcpkg-tool.override { doWrap = false; };
 
-  wild-wrapped =
+  wild =
     let
       ldWrapper = ../build-support/bintools-wrapper/ld-wrapper.sh;
     in
     wrapBintoolsWith {
-      bintools = wild;
+      bintools = wild-unwrapped;
       extraBuildCommands = ''
-        wrap wild ${ldWrapper} ${lib.getExe buildPackages.wild}
-        wrap ld.wild ${ldWrapper} ${lib.getExe buildPackages.wild}
-        wrap ${stdenv.cc.bintools.targetPrefix}ld.wild ${ldWrapper} ${lib.getExe buildPackages.wild}
-        wrap ${stdenv.cc.bintools.targetPrefix}ld ${ldWrapper} ${lib.getExe buildPackages.wild}
+        wrap wild ${ldWrapper} ${lib.getExe buildPackages.wild-unwrapped}
+        wrap ld.wild ${ldWrapper} ${lib.getExe buildPackages.wild-unwrapped}
+        wrap ${stdenv.cc.bintools.targetPrefix}ld.wild ${ldWrapper} ${lib.getExe buildPackages.wild-unwrapped}
+        wrap ${stdenv.cc.bintools.targetPrefix}ld ${ldWrapper} ${lib.getExe buildPackages.wild-unwrapped}
       '';
     };
 
