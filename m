From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ci: move the nixpkgs.config error-message tests out of pkgs.tests
Date: Sun, 09 Aug 2026 22:04:22 +0000
Message-ID: <550916.patch.2f6a77bdb718@nixpkgs.nixlore.dev>
In-Reply-To: <550916@nixpkgs.nixlore.dev>
References: <550916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550916/commits/2f6a77bdb71821179e85b7cc3ca6eda51bb74ed7
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is left of `config-nix-unit` still needs a real `nix` and a copy of
the Nixpkgs tree, and a derivation taking the whole tree as an input is
rebuilt on every pull request regardless of what that pull request
touched. Being an attribute of `pkgs.tests` it is also enumerated by
`nixpkgs-review`, which is meant to report the packages a change affects,
so it turned up in every review.

Move it beside `lib-tests` under `ci/`, where suites of this shape already
live, and build it from the workflow that builds `lib-tests`. The rebuild
still happens, but once per CI run rather than in every contributor's
review.

Take the copy through `lib.cleanSource` on the way. `builtins.path` on the
repository root also copies `.git` -- several gigabytes for a full clone --
and fails outright on a checkout holding a file the store cannot
represent, such as the socket `git fsmonitor--daemon` leaves behind when
`core.fsmonitor` is enabled.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 .github/workflows/build.yml    |  8 +++--
 ci/config-nix-unit/default.nix | 17 ++++++++++
 ci/config-nix-unit/tests.nix   | 57 ++++++++++++++++++++++++++++++++++
 ci/default.nix                 |  1 +
 pkgs/test/config-nix-unit.nix  | 56 ---------------------------------
 pkgs/test/default.nix          | 20 ------------
 6 files changed, 81 insertions(+), 78 deletions(-)
 create mode 100644 ci/config-nix-unit/default.nix
 create mode 100644 ci/config-nix-unit/tests.nix
 delete mode 100644 pkgs/test/config-nix-unit.nix

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 85d97df66d60..0a0116b9b572 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -35,8 +35,8 @@ jobs:
         include:
           - runner: ubuntu-24.04
             system: x86_64-linux
-            builds: [shell, manual-nixos, lib-tests, tarball]
-            desc: shell, docs, lib, tarball
+            builds: [shell, manual-nixos, lib-tests, config-nix-unit, tarball]
+            desc: shell, docs, lib, config, tarball
           - runner: ubuntu-24.04-arm
             system: aarch64-linux
             builds: [shell, manual-nixos, manual-nixpkgs]
@@ -97,6 +97,10 @@ jobs:
         if: contains(matrix.builds, 'lib-tests') && !cancelled()
         run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A lib-tests
 
+      - name: Build Nixpkgs config tests
+        if: contains(matrix.builds, 'config-nix-unit') && !cancelled()
+        run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A config-nix-unit
+
       - name: Build tarball
         if: contains(matrix.builds, 'tarball') && !cancelled()
         run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A tarball
diff --git a/ci/config-nix-unit/default.nix b/ci/config-nix-unit/default.nix
new file mode 100644
index 000000000000..1362c38a00de
--- /dev/null
+++ b/ci/config-nix-unit/default.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  nix-unit,
+  runCommand,
+  nixpkgs,
+}:
+
+runCommand "config-nix-unit"
+  {
+    nativeBuildInputs = [ nix-unit ];
+  }
+  ''
+    export HOME=$TMPDIR
+    nix-unit --eval-store "$HOME" ${./tests.nix} \
+      --arg nixpkgsPath "${lib.cleanSource nixpkgs}"
+    touch $out
+  ''
diff --git a/ci/config-nix-unit/tests.nix b/ci/config-nix-unit/tests.nix
new file mode 100644
index 000000000000..a55a8f06f4cb
--- /dev/null
+++ b/ci/config-nix-unit/tests.nix
@@ -0,0 +1,57 @@
+# Tests for `nixpkgs.config` that inspect evaluation *error messages*.
+#
+# Everything that can be asserted on values instead lives in
+# `pkgs/test/top-level`, where it runs at evaluation time and costs no build.
+# These tests remain here because `builtins.tryEval` reports only whether an
+# evaluation failed, never why, so the message can only be matched by a runner
+# such as nix-unit.
+#
+# Run with:
+#   nix-unit ci/config-nix-unit/tests.nix
+# or
+#   nix-build ci -A config-nix-unit
+#
+{
+  nixpkgsPath ? ../..,
+  pkgs ? import nixpkgsPath { },
+}:
+let
+  lib = pkgs.lib;
+
+  located = file: modules: map (lib.modules.setDefaultModuleLocation file) modules;
+in
+{
+  # Nixpkgs reports the file a conflicting `config` definition came from.
+  testConfigModuleLocations = {
+    expr =
+      (import nixpkgsPath {
+        config = located "some-file.nix" [
+          { fetchedSourceNameDefault = "versioned"; }
+          { fetchedSourceNameDefault = "full"; }
+        ];
+      }).config.fetchedSourceNameDefault;
+    expectedError = {
+      type = "ThrownError";
+      msg = ".*some-file.nix.*";
+    };
+  };
+
+  # The NixOS module forwards definitions unevaluated, so a conflict points at
+  # the NixOS module that defined it rather than at Nixpkgs internals.
+  testNixosConfigConflictLocation = {
+    expr =
+      (import (nixpkgsPath + "/nixos/lib/eval-config.nix") {
+        modules = [
+          { nixpkgs.hostPlatform = "x86_64-linux"; }
+        ]
+        ++ located "my-nixos-module.nix" [
+          { nixpkgs.config.fetchedSourceNameDefault = "versioned"; }
+          { nixpkgs.config.fetchedSourceNameDefault = "full"; }
+        ];
+      }).pkgs.config.fetchedSourceNameDefault;
+    expectedError = {
+      type = "ThrownError";
+      msg = ".*my-nixos-module.nix.*";
+    };
+  };
+}
diff --git a/ci/default.nix b/ci/default.nix
index 06fa75bbc38f..e80c76f52458 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -63,6 +63,7 @@ rec {
 
   # CI jobs
   lib-tests = import ../lib/tests/release.nix { inherit pkgs; };
+  config-nix-unit = pkgs.callPackage ../ci/config-nix-unit { nixpkgs = nixpkgs'; };
   manual-nixos = (import ../nixos/release.nix { }).manual.${system} or null;
   manual-nixpkgs = (import ../doc { pkgs = docPkgs; });
   nixpkgs-vet = pkgs.callPackage ./nixpkgs-vet.nix {
diff --git a/pkgs/test/config-nix-unit.nix b/pkgs/test/config-nix-unit.nix
deleted file mode 100644
index 214172ee2124..000000000000
--- a/pkgs/test/config-nix-unit.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-# Tests for `nixpkgs.config` that inspect evaluation *error messages*.
-#
-# Everything that can be asserted on a value lives in `pkgs/test/config.nix`,
-# where it runs at evaluation time and costs no build. These cases remain here
-# because `builtins.tryEval` reports only whether an evaluation failed, never
-# why, so the message can only be matched by a runner such as nix-unit.
-#
-# Run with:
-#   nix-unit pkgs/test/config-nix-unit.nix
-# or
-#   nix-build -A tests.config-nix-unit
-#
-{
-  nixpkgsPath ? ../..,
-  pkgs ? import nixpkgsPath { },
-}:
-let
-  lib = pkgs.lib;
-
-  located = file: modules: map (lib.modules.setDefaultModuleLocation file) modules;
-in
-{
-  # Nixpkgs reports the file a conflicting `config` definition came from.
-  testConfigModuleLocations = {
-    expr =
-      (import nixpkgsPath {
-        config = located "some-file.nix" [
-          { fetchedSourceNameDefault = "versioned"; }
-          { fetchedSourceNameDefault = "full"; }
-        ];
-      }).config.fetchedSourceNameDefault;
-    expectedError = {
-      type = "ThrownError";
-      msg = ".*some-file.nix.*";
-    };
-  };
-
-  # The NixOS module forwards definitions unevaluated, so a conflict points at
-  # the NixOS module that defined it rather than at Nixpkgs internals.
-  testNixosConfigConflictLocation = {
-    expr =
-      (import (nixpkgsPath + "/nixos/lib/eval-config.nix") {
-        modules = [
-          { nixpkgs.hostPlatform = "x86_64-linux"; }
-        ]
-        ++ located "my-nixos-module.nix" [
-          { nixpkgs.config.fetchedSourceNameDefault = "versioned"; }
-          { nixpkgs.config.fetchedSourceNameDefault = "full"; }
-        ];
-      }).pkgs.config.fetchedSourceNameDefault;
-    expectedError = {
-      type = "ThrownError";
-      msg = ".*my-nixos-module.nix.*";
-    };
-  };
-}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 8fc201288c5e..35f3f2c8aa82 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -128,26 +128,6 @@ in
 
   config = callPackage ./config.nix { };
 
-  # Technically nix-unit binds to a fixed nix version
-  # We have tests in lib to test the module system itself against different nix-versions
-  # Based on this assumption (transitivity of correctness) this test should therefore also cover all tested nix-versions
-  config-nix-unit =
-    pkgs.runCommand "config-nix-unit"
-      {
-        nativeBuildInputs = [ pkgs.nix-unit ];
-      }
-      ''
-        export HOME=$TMPDIR
-        nix-unit --eval-store "$HOME" ${./config-nix-unit.nix} \
-          --arg nixpkgsPath "${
-            builtins.path {
-              path = pkgs.path;
-              name = "source";
-            }
-          }"
-        mkdir $out
-      '';
-
   top-level = callPackage ./top-level { };
 
   haskell = callPackage ./haskell { };
