From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.eval-perf: init with lazy-metadata regression test
Date: Wed, 15 Jul 2026 17:17:24 +0000
Message-ID: <542301.patch.06eff67b5856@nixpkgs.nixlore.dev>
In-Reply-To: <542301@nixpkgs.nixlore.dev>
References: <542301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542301/commits/06eff67b585600d0be588b9f673ff7a4d2281c27
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a home for tests of the evaluation behavior of the Nixpkgs tree
itself: they run a Nix evaluator against Nixpkgs inside the build
sandbox, using a scratch store (NIX_STORE_DIR) to observe what
evaluation writes to it.

The first test, lazy-metadata, is a regression test for
https://github.com/NixOS/nixpkgs/pull/539613: merely evaluating package
metadata (such as 'hello.name') must not instantiate any derivations,
i.e. no .drv files may be written to the store. Before that fix (and
the preceding darwin.stdenv commit), a metadata-only evaluation wrote
the .drv closure of the stdenv bootstrap to the store on every
supported system.

tests.eval-perf is a single aggregate derivation (individual tests
remain accessible through passthru), checks all supported systems in
one build and is restricted to one Hydra platform via
meta.hydraPlatforms. It is added to the unstable channel aggregate so
regressions block the channel.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/test/default.nix           |  2 ++
 pkgs/test/eval-perf/default.nix | 63 +++++++++++++++++++++++++++++++++
 pkgs/top-level/release.nix      |  1 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/test/eval-perf/default.nix

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index d02f45fb4884..257505397a22 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -128,6 +128,8 @@ in
 
   config = callPackage ./config.nix { };
 
+  eval-perf = callPackage ./eval-perf { };
+
   top-level = callPackage ./top-level { };
 
   haskell = callPackage ./haskell { };
diff --git a/pkgs/test/eval-perf/default.nix b/pkgs/test/eval-perf/default.nix
new file mode 100644
index 000000000000..acec78ad9d0e
--- /dev/null
+++ b/pkgs/test/eval-perf/default.nix
@@ -0,0 +1,63 @@
+# Tests for the evaluation behavior of the Nixpkgs tree itself: they run a
+# Nix evaluator against Nixpkgs inside the build sandbox, using a scratch
+# store (NIX_STORE_DIR) to observe what evaluation writes to it.
+#
+# Evaluation performance *measurements* tracked by Hydra live in
+# pkgs/top-level/metrics.nix instead.
+{
+  lib,
+  nix,
+  runCommand,
+  path,
+}:
+
+let
+  nixpkgs = lib.cleanSource path;
+
+  supportedSystems = builtins.fromJSON (
+    builtins.readFile ../../top-level/release-supported-systems.json
+  );
+
+  tests = {
+    # Merely evaluating package metadata (such as `hello.name`) must not
+    # instantiate any derivations, i.e. no .drv files may be written to the
+    # store. This regressed in the past through top-level assertions comparing
+    # derivations, which forces their outPaths:
+    # https://github.com/NixOS/nixpkgs/pull/539613
+    lazy-metadata = runCommand "test-eval-lazy-metadata" { nativeBuildInputs = [ nix ]; } ''
+      export NIX_STORE_DIR=$(mktemp -d)
+      export NIX_STATE_DIR=$(mktemp -d)
+      nix-store --init
+
+      for system in ${toString supportedSystems}; do
+        echo "checking that metadata evaluation on $system does not write to the store"
+        # --read-write-mode is required: in the default read-only mode of
+        # `nix-instantiate --eval`, outPaths are computed without writing
+        # .drv files, which would mask the regression.
+        nix-instantiate --eval --strict --show-trace --read-write-mode \
+          ${nixpkgs} -A hello.name --argstr system "$system" \
+          --option allow-import-from-derivation false > /dev/null
+      done
+
+      drvFiles=$(find "$NIX_STORE_DIR" -name '*.drv')
+      if [[ -n $drvFiles ]]; then
+        echo "Evaluating package metadata wrote $(echo "$drvFiles" | wc -l) .drv files to the store, for example:"
+        echo "$drvFiles" | head -n 10
+        echo "Most likely something forces derivation comparisons (and thus their outPaths) during evaluation of the Nixpkgs top level."
+        exit 1
+      fi
+
+      touch $out
+    '';
+  };
+in
+runCommand "test-eval-perf"
+  {
+    passthru = tests;
+    # The tests check all supported systems in a single build, so there is no
+    # point in Hydra building them more than once.
+    meta.hydraPlatforms = [ "x86_64-linux" ];
+  }
+  ''
+    echo ${toString (lib.attrValues tests)} > $out
+  ''
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 65c5490592e9..81df7a237798 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -172,6 +172,7 @@ let
         jobs.manual
         jobs.tests.lib-tests.x86_64-linux
         jobs.tests.pkgs-lib.formats-tests.x86_64-linux
+        jobs.tests.eval-perf.x86_64-linux
         jobs.stdenv.x86_64-linux
         jobs.cargo.x86_64-linux
         jobs.go.x86_64-linux
