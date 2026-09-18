From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] bats.libraries: run tests, update bats-detik
Date: Fri, 18 Sep 2026 20:20:39 +0000
Message-ID: <564706.patch.7ae571586284@nixpkgs.nixlore.dev>
In-Reply-To: <564706@nixpkgs.nixlore.dev>
References: <564706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564706/commits/7ae5715862844159431fab77c0b634b302b14c05
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bats/libraries.nix |  29 +++-
 pkgs/by-name/ba/bats/package.nix   | 235 ++++++++++++++++-------------
 2 files changed, 161 insertions(+), 103 deletions(-)

diff --git a/pkgs/by-name/ba/bats/libraries.nix b/pkgs/by-name/ba/bats/libraries.nix
index 3d5467f32764..0f554b185ea9 100644
--- a/pkgs/by-name/ba/bats/libraries.nix
+++ b/pkgs/by-name/ba/bats/libraries.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 }:
 {
   bats-assert = stdenv.mkDerivation (finalAttrs: {
@@ -39,6 +40,14 @@
       rev = "v${finalAttrs.version}";
       hash = "sha256-NJzpu1fGAw8zxRKFU2awiFM2Z3Va5WONAD2Nusgrf4o=";
     };
+    patches = [
+      # unreleased fix for test broken on macOS:
+      # not ok 149 temp_make() <var>: returns 1 and displays an error message if the directory can not be created
+      (fetchpatch {
+        url = "https://github.com/bats-core/bats-file/commit/7d839ca2a08db33e1014ae98d301c0e492f4f340.patch";
+        hash = "sha256-MLPWTrfrBvveE7EVp6jw2MVwNc0JxJuWpOuPrlPIgj8=";
+      })
+    ];
     dontBuild = true;
     installPhase = ''
       runHook preInstall
@@ -47,6 +56,22 @@
       cp -r src "$out/share/bats/bats-file"
       runHook postInstall
     '';
+    passthru.testPatch = ''
+      echo removing block/character special-device tests test/54-55
+      rm test/54* test/55*
+
+      echo removing ownership-changing tests test/59
+      rm test/59*
+
+      echo removing setuid/gid tests test/62* test/63*
+      rm test/62* test/63*
+
+    ''
+    + (lib.optionalString stdenv.hostPlatform.isDarwin ''
+      echo "removing stat-invoking tests that try to force BSD flags on macOS:" test/60*
+      echo can remove when https://github.com/bats-core/bats-file/issues/111 is fixed
+      rm test/60*
+    '');
     meta = {
       description = "Common filesystem assertions for Bats";
       platforms = lib.platforms.all;
@@ -58,12 +83,12 @@
 
   bats-detik = stdenv.mkDerivation (finalAttrs: {
     pname = "bats-detik";
-    version = "1.3.3";
+    version = "1.4.0";
     src = fetchFromGitHub {
       owner = "bats-core";
       repo = "bats-detik";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-NM8/WDiTOJORC6+pAa6tYJC7wnuMH9OP5LBaatXyaYw=";
+      hash = "sha256-vFR7i14adkbtTpJCx6WVzdboINHHoEEUODEZTOh840k=";
     };
     dontBuild = true;
     installPhase = ''
diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
index b3f58b58499d..1964f8bedebe 100644
--- a/pkgs/by-name/ba/bats/package.nix
+++ b/pkgs/by-name/ba/bats/package.nix
@@ -25,8 +25,12 @@
   kikit,
   locate-dominating-file,
   packcc,
+  python3, # just for testing bats-file
 }:
 
+let
+  libraries = callPackages ./libraries.nix { };
+in
 resholve.mkDerivation (finalAttrs: {
   pname = "bats";
   version = "1.14.0";
@@ -132,7 +136,7 @@ resholve.mkDerivation (finalAttrs: {
     };
   };
 
-  passthru.libraries = callPackages ./libraries.nix { };
+  passthru.libraries = libraries;
 
   passthru.withLibraries =
     selector:
@@ -156,106 +160,138 @@ resholve.mkDerivation (finalAttrs: {
       meta = removeAttrs finalAttrs.meta [ "position" ];
     };
 
-  passthru.tests = {
-    libraries =
-      let
-        testScript = writeText "bats-libraries-test-script" ''
-          setup() {
-            bats_load_library bats-support
-            bats_load_library bats-assert
-            bats_load_library bats-file
-            bats_load_library bats-detik/detik.bash
-
-            bats_require_minimum_version 1.5.0
-
-            TEST_TEMP_DIR="$(temp_make --prefix 'nixpkgs-bats-test')"
-          }
-
-          teardown() {
-            temp_del "$TEST_TEMP_DIR"
-          }
-
-          @test echo_hi {
-            run -0 echo hi
-            assert_output "hi"
-          }
-
-          @test cp_failure {
-            run ! cp
-            assert_line --index 0 "cp: missing file operand"
-            assert_line --index 1 "Try 'cp --help' for more information."
-          }
-
-          @test file_exists {
-            echo "hi" > "$TEST_TEMP_DIR/hello.txt"
-            assert_file_exist "$TEST_TEMP_DIR/hello.txt"
-            run cat "$TEST_TEMP_DIR/hello.txt"
-            assert_output "hi"
-          }
-        '';
-        batsWithLibraries = bats.withLibraries (p: [
-          p.bats-support
-          p.bats-assert
-          p.bats-file
-          p.bats-detik
-        ]);
-      in
-      runCommand "${bats.name}-with-libraries-test" { } ''
+  passthru.tests =
+    let
+      testBatsLibrary =
+        name: library:
+        stdenv.mkDerivation {
+          name = "test-${library.name}-${bats.version}";
+
+          src = library.src;
+          patches = library.patches;
+
+          dontBuild = true;
+          doCheck = true;
+
+          nativeCheckInputs = [
+            batsWithLibraries
+            python3 # just for bats-file
+          ];
+
+          checkPhase = ''
+            ${library.testPatch or ""}
+
+            echo global test patch for lib/*.bash test*/*.*
+            grep -n '/var/tmp' lib/*.bash test*/*.* || echo no "/var/tmp" hits1
+            grep -n '/tmp/' lib/*.bash test*/*.* || echo no "/tmp/" hits1
+
+            substituteInPlace lib/*.bash test*/*.* --replace-quiet '/var/tmp' '$TMPDIR' --replace-quiet '/tmp/' '$TMPDIR/'
+
+            bats test*/
+            touch "$out"
+          '';
+
+          meta = removeAttrs finalAttrs.meta [ "position" ];
+        };
+      testScript = writeText "bats-libraries-test-script" ''
+        setup() {
+          bats_load_library bats-support
+          bats_load_library bats-assert
+          bats_load_library bats-file
+          bats_load_library bats-detik/detik.bash
+
+          bats_require_minimum_version 1.5.0
+
+          TEST_TEMP_DIR="$(temp_make --prefix 'nixpkgs-bats-test')"
+        }
+
+        teardown() {
+          temp_del "$TEST_TEMP_DIR"
+        }
+
+        @test echo_hi {
+          run -0 echo hi
+          assert_output "hi"
+        }
+
+        @test cp_failure {
+          run ! cp
+          assert_line --index 0 "cp: missing file operand"
+          assert_line --index 1 "Try 'cp --help' for more information."
+        }
+
+        @test file_exists {
+          echo "hi" > "$TEST_TEMP_DIR/hello.txt"
+          assert_file_exist "$TEST_TEMP_DIR/hello.txt"
+          run cat "$TEST_TEMP_DIR/hello.txt"
+          assert_output "hi"
+        }
+      '';
+      batsWithLibraries = bats.withLibraries (p: [
+        p.bats-support
+        p.bats-assert
+        p.bats-file
+        p.bats-detik
+      ]);
+    in
+    {
+      libraries = runCommand "${bats.name}-with-libraries-test" { } ''
         ${lib.getExe batsWithLibraries} "${testScript}"
         touch "$out"
       '';
 
-    upstream = bats.unresholved.overrideAttrs (old: {
-      name = "${bats.name}-tests";
-      dontInstall = true; # just need the build directory
-      # after 411981, make-symlinks-relative breaks a parallelization test:
-      # "setup_file is not over parallelized"
-      dontRewriteSymlinks = true;
-      nativeInstallCheckInputs = [
-        ncurses
-        parallel # skips some tests if it can't detect
-        flock # skips some tests if it can't detect
-        procps
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ lsof ];
-      inherit doInstallCheck;
-      installCheckPhase = ''
-        # TODO: cut if https://github.com/bats-core/bats-core/issues/418 allows
-        sed -i '/test works even if PATH is reset/a skip "disabled for nix build"' test/bats.bats
-
-        # skip tests that assume bats `install.sh` will be in BATS_ROOT
-        rm test/root.bats
-
-      ''
-      + (lib.optionalString stdenv.hostPlatform.isDarwin ''
-        # skip new timeout tests which are failing on macOS for unclear reasons
-        # This might relate to procps not having a pkill?
-        rm test/timeout.bats
-      '')
-      + ''
-
-        # test generates file with absolute shebang dynamically
-        substituteInPlace test/install.bats --replace \
-          "/usr/bin/env bash" "${bash}/bin/bash"
-
-        ${bats}/bin/bats test
-        touch $out
-      '';
-    });
-
-    # to see when updates would break things, include packages
-    # that use nixpkgs' bats for testing (as long as they
-    # aren't massive builds)
-    inherit bash-preexec locate-dominating-file;
-    resholve = resholve.tests.cli;
-  }
-  // lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
-    # TODO:
-    # - kikit's kicad dependency is marked broken on darwin atm
-    #   may be able to fold this up if that resolves.
-    # - packcc's tests currently broken on darwin (apr 2026)
-    inherit kikit packcc;
-  };
+      upstream = bats.unresholved.overrideAttrs (old: {
+        name = "${bats.name}-tests";
+        dontInstall = true; # just need the build directory
+        # after 411981, make-symlinks-relative breaks a parallelization test:
+        # "setup_file is not over parallelized"
+        dontRewriteSymlinks = true;
+        nativeInstallCheckInputs = [
+          ncurses
+          parallel # skips some tests if it can't detect
+          flock # skips some tests if it can't detect
+          procps
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [ lsof ];
+        inherit doInstallCheck;
+        installCheckPhase = ''
+          # TODO: cut if https://github.com/bats-core/bats-core/issues/418 allows
+          sed -i '/test works even if PATH is reset/a skip "disabled for nix build"' test/bats.bats
+
+          # skip tests that assume bats `install.sh` will be in BATS_ROOT
+          rm test/root.bats
+
+        ''
+        + (lib.optionalString stdenv.hostPlatform.isDarwin ''
+          # skip new timeout tests which are failing on macOS for unclear reasons
+          # This might relate to procps not having a pkill?
+          rm test/timeout.bats
+        '')
+        + ''
+
+          # test generates file with absolute shebang dynamically
+          substituteInPlace test/install.bats --replace \
+            "/usr/bin/env bash" "${bash}/bin/bash"
+
+          ${bats}/bin/bats test
+          touch $out
+        '';
+      });
+
+      # to see when updates would break things, include packages
+      # that use nixpkgs' bats for testing (as long as they
+      # aren't massive builds)
+      inherit bash-preexec locate-dominating-file;
+      resholve = resholve.tests.cli;
+    }
+    // lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+      # TODO:
+      # - kikit's kicad dependency is marked broken on darwin atm
+      #   may be able to fold this up if that resolves.
+      # - packcc's tests currently broken on darwin (apr 2026)
+      inherit kikit packcc;
+    }
+    // builtins.mapAttrs testBatsLibrary libraries;
 
   meta = {
     homepage = "https://github.com/bats-core/bats-core";
@@ -263,10 +299,7 @@ resholve.mkDerivation (finalAttrs: {
     longDescription = ''
       Bats can be extended with libraries. The available libraries are:
 
-      - `bats-assert`
-      - `bats-file`
-      - `bats-detik`
-      - `bats-support`
+      ${builtins.concatStringsSep "\n" (lib.mapAttrsToList (name: library: "- `${name}`") libraries)}
 
       An example of building this package with a few libraries:
       ```nix
