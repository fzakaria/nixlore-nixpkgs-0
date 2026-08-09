From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ci/config-nix-unit: check NIXPKGS_CONFIG does not leak into NixOS
Date: Sun, 09 Aug 2026 22:04:23 +0000
Message-ID: <550916.patch.5bf3fb0408bb@nixpkgs.nixlore.dev>
In-Reply-To: <550916@nixpkgs.nixlore.dev>
References: <550916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550916/commits/5bf3fb0408bb3734f0a934d219a23124a8e2a86a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/top-level/impure.nix` reads `$NIXPKGS_CONFIG` whenever Nixpkgs is
imported without a `config` argument. The NixOS module used to guard
against that with an explicit `config = { }`; it now passes the
`nixpkgs.config` definitions as modules, which guards the same thing by
construction. Neither arrangement was ever checked.

Point `$NIXPKGS_CONFIG` at a file around the nix-unit run and assert that
a package set built by the NixOS module still sees the declared default,
along with a control asserting that a plain `import <nixpkgs> { }` does
pick that file up. Without the control the first case would also pass if
the variable were never visible to the evaluation at all.

This cannot join the evaluation-time cases in `pkgs/test/config.nix`,
because it needs a controlled process environment and only a derivation
gives us one.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 ci/config-nix-unit/default.nix |  9 +++++++++
 ci/config-nix-unit/tests.nix   | 35 ++++++++++++++++++++++++++--------
 2 files changed, 36 insertions(+), 8 deletions(-)

diff --git a/ci/config-nix-unit/default.nix b/ci/config-nix-unit/default.nix
index 1362c38a00de..59e2d0ae0e6b 100644
--- a/ci/config-nix-unit/default.nix
+++ b/ci/config-nix-unit/default.nix
@@ -11,6 +11,15 @@ runCommand "config-nix-unit"
   }
   ''
     export HOME=$TMPDIR
+
+    # `pkgs/top-level/impure.nix` falls back to this file when Nixpkgs is
+    # imported without a `config` argument. The tests use it to tell apart
+    # "config was passed explicitly" from "config came from the environment",
+    # which is why they need a controlled environment and cannot run at
+    # evaluation time.
+    echo '{ allowUnfree = true; }' > "$TMPDIR/nixpkgs-config.nix"
+    export NIXPKGS_CONFIG="$TMPDIR/nixpkgs-config.nix"
+
     nix-unit --eval-store "$HOME" ${./tests.nix} \
       --arg nixpkgsPath "${lib.cleanSource nixpkgs}"
     touch $out
diff --git a/ci/config-nix-unit/tests.nix b/ci/config-nix-unit/tests.nix
index a55a8f06f4cb..0345f209beac 100644
--- a/ci/config-nix-unit/tests.nix
+++ b/ci/config-nix-unit/tests.nix
@@ -1,16 +1,16 @@
-# Tests for `nixpkgs.config` that inspect evaluation *error messages*.
+# Tests for `nixpkgs.config` that cannot run at evaluation time, either
+# because they match the text of an error, which `builtins.tryEval` never
+# exposes, or because they depend on the process environment.
 #
-# Everything that can be asserted on values instead lives in
-# `pkgs/test/top-level`, where it runs at evaluation time and costs no build.
-# These tests remain here because `builtins.tryEval` reports only whether an
-# evaluation failed, never why, so the message can only be matched by a runner
-# such as nix-unit.
+# Everything that can be asserted on a value lives in `pkgs/test/config.nix`,
+# where it runs at evaluation time and costs no build.
 #
 # Run with:
-#   nix-unit ci/config-nix-unit/tests.nix
-# or
 #   nix-build ci -A config-nix-unit
 #
+# Running `nix-unit` on this file directly requires `$NIXPKGS_CONFIG` to point
+# at a file containing `{ allowUnfree = true; }`, which `./default.nix` sets up.
+#
 {
   nixpkgsPath ? ../..,
   pkgs ? import nixpkgsPath { },
@@ -54,4 +54,23 @@ in
       msg = ".*my-nixos-module.nix.*";
     };
   };
+
+  # Control for the test below: importing Nixpkgs without a `config` argument
+  # does read `$NIXPKGS_CONFIG`. Without this, a NixOS package set could look
+  # unaffected by the environment merely because the variable was never seen.
+  testEnvironmentConfigIsRead = {
+    expr = (import nixpkgsPath { }).config.allowUnfree;
+    expected = true;
+  };
+
+  # The NixOS module always passes `config`, so `$NIXPKGS_CONFIG` must not
+  # reach a package set it built. This is what the module's former explicit
+  # `config = { }` protected, before the definitions were passed as modules.
+  testNixosConfigIgnoresEnvironment = {
+    expr =
+      (import (nixpkgsPath + "/nixos/lib/eval-config.nix") {
+        modules = [ { nixpkgs.hostPlatform = "x86_64-linux"; } ];
+      }).pkgs.config.allowUnfree;
+    expected = false;
+  };
 }
