From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] idris2: Move to by-name
Date: Mon, 22 Sep 2025 02:20:58 +0000
Message-ID: <445120.patch.8496210f3d38@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120/commits/8496210f3d38c148e950c7e45134267da5b19add
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idris2/package.nix            | 119 ++++++++
 pkgs/by-name/id/idris2/tests.nix              | 263 ++++++++++++++++++
 pkgs/development/compilers/idris2/default.nix |   6 +-
 pkgs/development/compilers/idris2/idris2.nix  | 119 --------
 pkgs/development/compilers/idris2/tests.nix   | 263 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 6 files changed, 384 insertions(+), 388 deletions(-)
 create mode 100644 pkgs/by-name/id/idris2/package.nix
 create mode 100644 pkgs/by-name/id/idris2/tests.nix
 delete mode 100644 pkgs/development/compilers/idris2/idris2.nix
 delete mode 100644 pkgs/development/compilers/idris2/tests.nix

diff --git a/pkgs/by-name/id/idris2/package.nix b/pkgs/by-name/id/idris2/package.nix
new file mode 100644
index 000000000000..b34cda66e497
--- /dev/null
+++ b/pkgs/by-name/id/idris2/package.nix
@@ -0,0 +1,119 @@
+# Almost 1:1 copy of idris2's nix/package.nix. Some work done in their flake.nix
+# we do here instead.
+{
+  stdenv,
+  lib,
+  chez,
+  chez-racket,
+  clang,
+  gmp,
+  fetchFromGitHub,
+  makeWrapper,
+  gambit,
+  nodejs,
+  zsh,
+  callPackage,
+}:
+
+# NOTICE: An `idris2WithPackages` is available at: https://github.com/claymager/idris2-pkgs
+
+let
+  platformChez =
+    if (stdenv.system == "x86_64-linux") || (lib.versionAtLeast chez.version "10.0.0") then
+      chez
+    else
+      chez-racket;
+in
+stdenv.mkDerivation rec {
+  pname = "idris2";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "idris-lang";
+    repo = "Idris2";
+    rev = "v${version}";
+    sha256 = "sha256-VwveX3fZfrxEsytpbOc5Tm6rySpLFhTt5132J6rmrmM=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    makeWrapper
+    clang
+    platformChez
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ zsh ];
+  buildInputs = [
+    platformChez
+    gmp
+  ];
+
+  prePatch = ''
+    patchShebangs --build tests
+  '';
+
+  makeFlags = [ "PREFIX=$(out)" ] ++ lib.optional stdenv.hostPlatform.isDarwin "OS=";
+
+  # The name of the main executable of pkgs.chez is `scheme`
+  buildFlags = [
+    "bootstrap"
+    "SCHEME=scheme"
+  ];
+
+  checkTarget = "test";
+  nativeCheckInputs = [
+    gambit
+    nodejs
+  ]; # racket ];
+  checkFlags = [ "INTERACTIVE=" ];
+
+  # TODO: Move this into its own derivation, such that this can be changed
+  #       without having to recompile idris2 every time.
+  postInstall =
+    let
+      name = "${pname}-${version}";
+      globalLibraries = [
+        "\\$HOME/.nix-profile/lib/${name}"
+        "/run/current-system/sw/lib/${name}"
+        "$out/${name}"
+      ];
+      globalLibrariesPath = builtins.concatStringsSep ":" globalLibraries;
+    in
+    ''
+      # Remove existing idris2 wrapper that sets incorrect LD_LIBRARY_PATH
+      rm $out/bin/idris2
+      # The only thing we need from idris2_app is the actual binary
+      mv $out/bin/idris2_app/idris2.so $out/bin/idris2
+      rm $out/bin/idris2_app/*
+      rmdir $out/bin/idris2_app
+      # idris2 needs to find scheme at runtime to compile
+      # idris2 installs packages with --install into the path given by
+      #   IDRIS2_PREFIX. We set that to a default of ~/.idris2, to mirror the
+      #   behaviour of the standard Makefile install.
+      # TODO: Make support libraries their own derivation such that
+      #       overriding LD_LIBRARY_PATH is unnecessary
+      wrapProgram "$out/bin/idris2" \
+        --set-default CHEZ "${platformChez}/bin/scheme" \
+        --run 'export IDRIS2_PREFIX=''${IDRIS2_PREFIX-"$HOME/.idris2"}' \
+        --suffix IDRIS2_LIBS ':' "$out/${name}/lib" \
+        --suffix IDRIS2_DATA ':' "$out/${name}/support" \
+        --suffix IDRIS2_PACKAGE_PATH ':' "${globalLibrariesPath}" \
+        --suffix DYLD_LIBRARY_PATH ':' "$out/${name}/lib" \
+        --suffix LD_LIBRARY_PATH ':' "$out/${name}/lib"
+    '';
+
+  # Run package tests
+  passthru.tests = callPackage ./tests.nix { inherit pname; };
+
+  meta = {
+    description = "Purely functional programming language with first class types";
+    mainProgram = "idris2";
+    homepage = "https://github.com/idris-lang/Idris2";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      fabianhjr
+      wchresta
+      mattpolzin
+    ];
+    inherit (chez.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/id/idris2/tests.nix b/pkgs/by-name/id/idris2/tests.nix
new file mode 100644
index 000000000000..b26227d7c4ed
--- /dev/null
+++ b/pkgs/by-name/id/idris2/tests.nix
@@ -0,0 +1,263 @@
+{
+  stdenv,
+  runCommand,
+  lib,
+  pname,
+  idris2,
+  idris2Packages,
+  zsh,
+  tree,
+}:
+
+let
+  testCompileAndRun =
+    {
+      testName,
+      code,
+      want,
+      packages ? [ ],
+    }:
+    let
+      packageString = builtins.concatStringsSep " " (map (p: "--package " + p) packages);
+    in
+    runCommand "${pname}-${testName}"
+      {
+        meta.timeout = 60;
+
+        # with idris2 compiled binaries assume zsh is available on darwin, but that
+        # is not the case with pure nix environments. Thus, we need to include zsh
+        # when we build for darwin in tests. While this is impure, this is also what
+        # we find in real darwin hosts.
+        nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ zsh ];
+      }
+      ''
+        set -eo pipefail
+
+        cat > packageTest.idr <<HERE
+        ${code}
+        HERE
+
+        ${idris2}/bin/idris2 ${packageString} -o packageTest packageTest.idr
+
+        GOT=$(./build/exec/packageTest)
+
+        if [ "$GOT" = "${want}" ]; then
+          echo "${testName} SUCCESS: '$GOT' = '${want}'"
+        else
+          >&2 echo "Got '$GOT', want: '${want}'"
+          exit 1
+        fi
+
+        touch $out
+      '';
+
+  testBuildIdris =
+    {
+      testName,
+      buildIdrisArgs,
+      # function that takes result of `buildIdris` and transforms it (commonly
+      # by calling `.executable` or `.library {}` upon it):
+      transformBuildIdrisOutput,
+      expectedTree,
+    }:
+    let
+      idrisPkg = transformBuildIdrisOutput (idris2Packages.buildIdris buildIdrisArgs);
+    in
+    runCommand "${pname}-${testName}"
+      {
+        meta.timeout = 60;
+
+        nativeBuildInputs = [ tree ];
+      }
+      ''
+        GOT="$(tree ${idrisPkg} | tail -n +2)"
+
+        if [ "$GOT" = '${expectedTree}' ]; then
+          echo "${testName} SUCCESS"
+        else
+          >&2 echo "Got:
+          $GOT"
+          >&2 echo 'want:
+          ${expectedTree}'
+          exit 1
+        fi
+
+        touch $out
+      '';
+in
+{
+  # Simple hello world compiles, runs and outputs as expected
+  helloWorld = testCompileAndRun {
+    testName = "hello-world";
+    code = ''
+      module Main
+
+      main : IO ()
+      main = putStrLn "Hello World!"
+    '';
+    want = "Hello World!";
+  };
+
+  # Data.Vect.Sort is available via --package contrib
+  useContrib = testCompileAndRun {
+    testName = "use-contrib";
+    packages = [ "contrib" ];
+    code = ''
+      module Main
+
+      import Data.Vect
+      import Data.Vect.Sort  -- from contrib
+
+      vect : Vect 3 Int
+      vect = 3 :: 1 :: 5 :: Nil
+
+      main : IO ()
+      main = putStrLn $ show (sort vect)
+    '';
+    want = "[1, 3, 5]";
+  };
+
+  buildLibrary = testBuildIdris {
+    testName = "library-package";
+    buildIdrisArgs = {
+      ipkgName = "pkg";
+      idrisLibraries = [ idris2Packages.idris2Api ];
+      src = runCommand "library-package-src" { } ''
+        mkdir $out
+
+        cat > $out/Main.idr <<EOF
+        module Main
+
+        import Compiler.ANF -- from Idris2Api
+
+        hello : String
+        hello = "world"
+        EOF
+
+        cat > $out/pkg.ipkg <<EOF
+        package pkg
+        modules = Main
+        depends = idris2
+        EOF
+      '';
+    };
+    transformBuildIdrisOutput = pkg: pkg.library { withSource = false; };
+    expectedTree = ''
+      `-- lib
+          `-- idris2-0.7.0
+              `-- pkg-0
+                  |-- 2023090800
+                  |   |-- Main.ttc
+                  |   `-- Main.ttm
+                  `-- pkg.ipkg
+
+      5 directories, 3 files'';
+  };
+
+  buildLibraryWithSource = testBuildIdris {
+    testName = "library-with-source-package";
+    buildIdrisArgs = {
+      ipkgName = "pkg";
+      idrisLibraries = [ idris2Packages.idris2Api ];
+      src = runCommand "library-package-src" { } ''
+        mkdir $out
+
+        cat > $out/Main.idr <<EOF
+        module Main
+
+        import Compiler.ANF -- from Idris2Api
+
+        hello : String
+        hello = "world"
+        EOF
+
+        cat > $out/pkg.ipkg <<EOF
+        package pkg
+        modules = Main
+        depends = idris2
+        EOF
+      '';
+    };
+    transformBuildIdrisOutput = pkg: pkg.library { withSource = true; };
+    expectedTree = ''
+      `-- lib
+          `-- idris2-0.7.0
+              `-- pkg-0
+                  |-- 2023090800
+                  |   |-- Main.ttc
+                  |   `-- Main.ttm
+                  |-- Main.idr
+                  `-- pkg.ipkg
+
+      5 directories, 4 files'';
+  };
+
+  buildLibraryWithSourceRetroactively = testBuildIdris {
+    testName = "library-with-source-retro-package";
+    buildIdrisArgs = {
+      ipkgName = "pkg";
+      idrisLibraries = [ idris2Packages.idris2Api ];
+      src = runCommand "library-package-src" { } ''
+        mkdir $out
+
+        cat > $out/Main.idr <<EOF
+        module Main
+
+        import Compiler.ANF -- from Idris2Api
+
+        hello : String
+        hello = "world"
+        EOF
+
+        cat > $out/pkg.ipkg <<EOF
+        package pkg
+        modules = Main
+        depends = idris2
+        EOF
+      '';
+    };
+    transformBuildIdrisOutput = pkg: pkg.library'.withSource;
+    expectedTree = ''
+      `-- lib
+          `-- idris2-0.7.0
+              `-- pkg-0
+                  |-- 2023090800
+                  |   |-- Main.ttc
+                  |   `-- Main.ttm
+                  |-- Main.idr
+                  `-- pkg.ipkg
+
+      5 directories, 4 files'';
+  };
+
+  buildExecutable = testBuildIdris {
+    testName = "executable-package";
+    buildIdrisArgs = {
+      ipkgName = "pkg";
+      idrisLibraries = [ ];
+      src = runCommand "executable-package-src" { } ''
+        mkdir $out
+
+        cat > $out/Main.idr <<EOF
+        module Main
+
+        main : IO ()
+        main = putStrLn "hi"
+        EOF
+
+        cat > $out/pkg.ipkg <<EOF
+        package pkg
+        modules = Main
+        main = Main
+        executable = mypkg
+        EOF
+      '';
+    };
+    transformBuildIdrisOutput = pkg: pkg.executable;
+    expectedTree = ''
+      `-- bin
+          `-- mypkg
+
+      2 directories, 1 file'';
+  };
+}
diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index 57031f673d3e..1083a9b653f8 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -1,10 +1,8 @@
-{ callPackage }:
+{ callPackage, idris2 }:
 {
-  idris2 = callPackage ./idris2.nix { };
+  inherit idris2;
   idris2Api = callPackage ./idris2-api.nix { };
   idris2Lsp = callPackage ./idris2-lsp.nix { };
-
   pack = callPackage ./pack.nix { };
-
   buildIdris = callPackage ./build-idris.nix { };
 }
diff --git a/pkgs/development/compilers/idris2/idris2.nix b/pkgs/development/compilers/idris2/idris2.nix
deleted file mode 100644
index b34cda66e497..000000000000
--- a/pkgs/development/compilers/idris2/idris2.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-# Almost 1:1 copy of idris2's nix/package.nix. Some work done in their flake.nix
-# we do here instead.
-{
-  stdenv,
-  lib,
-  chez,
-  chez-racket,
-  clang,
-  gmp,
-  fetchFromGitHub,
-  makeWrapper,
-  gambit,
-  nodejs,
-  zsh,
-  callPackage,
-}:
-
-# NOTICE: An `idris2WithPackages` is available at: https://github.com/claymager/idris2-pkgs
-
-let
-  platformChez =
-    if (stdenv.system == "x86_64-linux") || (lib.versionAtLeast chez.version "10.0.0") then
-      chez
-    else
-      chez-racket;
-in
-stdenv.mkDerivation rec {
-  pname = "idris2";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "idris-lang";
-    repo = "Idris2";
-    rev = "v${version}";
-    sha256 = "sha256-VwveX3fZfrxEsytpbOc5Tm6rySpLFhTt5132J6rmrmM=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    makeWrapper
-    clang
-    platformChez
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ zsh ];
-  buildInputs = [
-    platformChez
-    gmp
-  ];
-
-  prePatch = ''
-    patchShebangs --build tests
-  '';
-
-  makeFlags = [ "PREFIX=$(out)" ] ++ lib.optional stdenv.hostPlatform.isDarwin "OS=";
-
-  # The name of the main executable of pkgs.chez is `scheme`
-  buildFlags = [
-    "bootstrap"
-    "SCHEME=scheme"
-  ];
-
-  checkTarget = "test";
-  nativeCheckInputs = [
-    gambit
-    nodejs
-  ]; # racket ];
-  checkFlags = [ "INTERACTIVE=" ];
-
-  # TODO: Move this into its own derivation, such that this can be changed
-  #       without having to recompile idris2 every time.
-  postInstall =
-    let
-      name = "${pname}-${version}";
-      globalLibraries = [
-        "\\$HOME/.nix-profile/lib/${name}"
-        "/run/current-system/sw/lib/${name}"
-        "$out/${name}"
-      ];
-      globalLibrariesPath = builtins.concatStringsSep ":" globalLibraries;
-    in
-    ''
-      # Remove existing idris2 wrapper that sets incorrect LD_LIBRARY_PATH
-      rm $out/bin/idris2
-      # The only thing we need from idris2_app is the actual binary
-      mv $out/bin/idris2_app/idris2.so $out/bin/idris2
-      rm $out/bin/idris2_app/*
-      rmdir $out/bin/idris2_app
-      # idris2 needs to find scheme at runtime to compile
-      # idris2 installs packages with --install into the path given by
-      #   IDRIS2_PREFIX. We set that to a default of ~/.idris2, to mirror the
-      #   behaviour of the standard Makefile install.
-      # TODO: Make support libraries their own derivation such that
-      #       overriding LD_LIBRARY_PATH is unnecessary
-      wrapProgram "$out/bin/idris2" \
-        --set-default CHEZ "${platformChez}/bin/scheme" \
-        --run 'export IDRIS2_PREFIX=''${IDRIS2_PREFIX-"$HOME/.idris2"}' \
-        --suffix IDRIS2_LIBS ':' "$out/${name}/lib" \
-        --suffix IDRIS2_DATA ':' "$out/${name}/support" \
-        --suffix IDRIS2_PACKAGE_PATH ':' "${globalLibrariesPath}" \
-        --suffix DYLD_LIBRARY_PATH ':' "$out/${name}/lib" \
-        --suffix LD_LIBRARY_PATH ':' "$out/${name}/lib"
-    '';
-
-  # Run package tests
-  passthru.tests = callPackage ./tests.nix { inherit pname; };
-
-  meta = {
-    description = "Purely functional programming language with first class types";
-    mainProgram = "idris2";
-    homepage = "https://github.com/idris-lang/Idris2";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      fabianhjr
-      wchresta
-      mattpolzin
-    ];
-    inherit (chez.meta) platforms;
-  };
-}
diff --git a/pkgs/development/compilers/idris2/tests.nix b/pkgs/development/compilers/idris2/tests.nix
deleted file mode 100644
index b26227d7c4ed..000000000000
--- a/pkgs/development/compilers/idris2/tests.nix
+++ /dev/null
@@ -1,263 +0,0 @@
-{
-  stdenv,
-  runCommand,
-  lib,
-  pname,
-  idris2,
-  idris2Packages,
-  zsh,
-  tree,
-}:
-
-let
-  testCompileAndRun =
-    {
-      testName,
-      code,
-      want,
-      packages ? [ ],
-    }:
-    let
-      packageString = builtins.concatStringsSep " " (map (p: "--package " + p) packages);
-    in
-    runCommand "${pname}-${testName}"
-      {
-        meta.timeout = 60;
-
-        # with idris2 compiled binaries assume zsh is available on darwin, but that
-        # is not the case with pure nix environments. Thus, we need to include zsh
-        # when we build for darwin in tests. While this is impure, this is also what
-        # we find in real darwin hosts.
-        nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ zsh ];
-      }
-      ''
-        set -eo pipefail
-
-        cat > packageTest.idr <<HERE
-        ${code}
-        HERE
-
-        ${idris2}/bin/idris2 ${packageString} -o packageTest packageTest.idr
-
-        GOT=$(./build/exec/packageTest)
-
-        if [ "$GOT" = "${want}" ]; then
-          echo "${testName} SUCCESS: '$GOT' = '${want}'"
-        else
-          >&2 echo "Got '$GOT', want: '${want}'"
-          exit 1
-        fi
-
-        touch $out
-      '';
-
-  testBuildIdris =
-    {
-      testName,
-      buildIdrisArgs,
-      # function that takes result of `buildIdris` and transforms it (commonly
-      # by calling `.executable` or `.library {}` upon it):
-      transformBuildIdrisOutput,
-      expectedTree,
-    }:
-    let
-      idrisPkg = transformBuildIdrisOutput (idris2Packages.buildIdris buildIdrisArgs);
-    in
-    runCommand "${pname}-${testName}"
-      {
-        meta.timeout = 60;
-
-        nativeBuildInputs = [ tree ];
-      }
-      ''
-        GOT="$(tree ${idrisPkg} | tail -n +2)"
-
-        if [ "$GOT" = '${expectedTree}' ]; then
-          echo "${testName} SUCCESS"
-        else
-          >&2 echo "Got:
-          $GOT"
-          >&2 echo 'want:
-          ${expectedTree}'
-          exit 1
-        fi
-
-        touch $out
-      '';
-in
-{
-  # Simple hello world compiles, runs and outputs as expected
-  helloWorld = testCompileAndRun {
-    testName = "hello-world";
-    code = ''
-      module Main
-
-      main : IO ()
-      main = putStrLn "Hello World!"
-    '';
-    want = "Hello World!";
-  };
-
-  # Data.Vect.Sort is available via --package contrib
-  useContrib = testCompileAndRun {
-    testName = "use-contrib";
-    packages = [ "contrib" ];
-    code = ''
-      module Main
-
-      import Data.Vect
-      import Data.Vect.Sort  -- from contrib
-
-      vect : Vect 3 Int
-      vect = 3 :: 1 :: 5 :: Nil
-
-      main : IO ()
-      main = putStrLn $ show (sort vect)
-    '';
-    want = "[1, 3, 5]";
-  };
-
-  buildLibrary = testBuildIdris {
-    testName = "library-package";
-    buildIdrisArgs = {
-      ipkgName = "pkg";
-      idrisLibraries = [ idris2Packages.idris2Api ];
-      src = runCommand "library-package-src" { } ''
-        mkdir $out
-
-        cat > $out/Main.idr <<EOF
-        module Main
-
-        import Compiler.ANF -- from Idris2Api
-
-        hello : String
-        hello = "world"
-        EOF
-
-        cat > $out/pkg.ipkg <<EOF
-        package pkg
-        modules = Main
-        depends = idris2
-        EOF
-      '';
-    };
-    transformBuildIdrisOutput = pkg: pkg.library { withSource = false; };
-    expectedTree = ''
-      `-- lib
-          `-- idris2-0.7.0
-              `-- pkg-0
-                  |-- 2023090800
-                  |   |-- Main.ttc
-                  |   `-- Main.ttm
-                  `-- pkg.ipkg
-
-      5 directories, 3 files'';
-  };
-
-  buildLibraryWithSource = testBuildIdris {
-    testName = "library-with-source-package";
-    buildIdrisArgs = {
-      ipkgName = "pkg";
-      idrisLibraries = [ idris2Packages.idris2Api ];
-      src = runCommand "library-package-src" { } ''
-        mkdir $out
-
-        cat > $out/Main.idr <<EOF
-        module Main
-
-        import Compiler.ANF -- from Idris2Api
-
-        hello : String
-        hello = "world"
-        EOF
-
-        cat > $out/pkg.ipkg <<EOF
-        package pkg
-        modules = Main
-        depends = idris2
-        EOF
-      '';
-    };
-    transformBuildIdrisOutput = pkg: pkg.library { withSource = true; };
-    expectedTree = ''
-      `-- lib
-          `-- idris2-0.7.0
-              `-- pkg-0
-                  |-- 2023090800
-                  |   |-- Main.ttc
-                  |   `-- Main.ttm
-                  |-- Main.idr
-                  `-- pkg.ipkg
-
-      5 directories, 4 files'';
-  };
-
-  buildLibraryWithSourceRetroactively = testBuildIdris {
-    testName = "library-with-source-retro-package";
-    buildIdrisArgs = {
-      ipkgName = "pkg";
-      idrisLibraries = [ idris2Packages.idris2Api ];
-      src = runCommand "library-package-src" { } ''
-        mkdir $out
-
-        cat > $out/Main.idr <<EOF
-        module Main
-
-        import Compiler.ANF -- from Idris2Api
-
-        hello : String
-        hello = "world"
-        EOF
-
-        cat > $out/pkg.ipkg <<EOF
-        package pkg
-        modules = Main
-        depends = idris2
-        EOF
-      '';
-    };
-    transformBuildIdrisOutput = pkg: pkg.library'.withSource;
-    expectedTree = ''
-      `-- lib
-          `-- idris2-0.7.0
-              `-- pkg-0
-                  |-- 2023090800
-                  |   |-- Main.ttc
-                  |   `-- Main.ttm
-                  |-- Main.idr
-                  `-- pkg.ipkg
-
-      5 directories, 4 files'';
-  };
-
-  buildExecutable = testBuildIdris {
-    testName = "executable-package";
-    buildIdrisArgs = {
-      ipkgName = "pkg";
-      idrisLibraries = [ ];
-      src = runCommand "executable-package-src" { } ''
-        mkdir $out
-
-        cat > $out/Main.idr <<EOF
-        module Main
-
-        main : IO ()
-        main = putStrLn "hi"
-        EOF
-
-        cat > $out/pkg.ipkg <<EOF
-        package pkg
-        modules = Main
-        main = Main
-        executable = mypkg
-        EOF
-      '';
-    };
-    transformBuildIdrisOutput = pkg: pkg.executable;
-    expectedTree = ''
-      `-- bin
-          `-- mypkg
-
-      2 directories, 1 file'';
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c967d8f89074..4c4bf0ac88c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5048,8 +5048,6 @@ with pkgs;
 
   idris2Packages = recurseIntoAttrs (callPackage ../development/compilers/idris2 { });
 
-  inherit (idris2Packages) idris2;
-
   inherit (callPackage ../development/tools/database/indradb { })
     indradb-server
     indradb-client
