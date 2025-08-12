From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] buildEnv: explicitly set __structuredAttrs = false
Date: Tue, 12 Aug 2025 00:20:55 +0000
Message-ID: <432957.patch.1b0981b3cbf6@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/1b0981b3cbf6132eb0a557a1fb1be51cd0f3b7e1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builder.pl reads all configuration from %ENV, which is fundamentally
incompatible with __structuredAttrs = true (values go into a JSON file
instead). Explicitly opt out so buildEnv doesn't break when
structuredAttrsByDefault is enabled.

The override is placed in the final merge block so it cannot be
circumvented via derivationArgs.

Update the structuredAttrs test from asserting build failure to
verifying that the override works: the build succeeds even when
derivationArgs.__structuredAttrs = true, and eval tests confirm the
attribute is always false.

Suggested-by: Sietse Ringers <SFrijters>
---
 pkgs/build-support/buildenv/default.nix |  4 ++
 pkgs/test/buildenv.nix                  | 55 +++++++++++++++++++------
 2 files changed, 46 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index a3d8f38808d0..08a271080655 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -144,6 +144,10 @@ lib.makeOverridable (
         pkgs = builtins.toJSON chosenOutputs;
         extraPathsFrom = lib.optionalString finalAttrs.includeClosures (writeClosure pathsForClosure);
 
+        # Explicitly opt out: builder.pl reads all configuration from %ENV,
+        # which is fundamentally incompatible with __structuredAttrs = true.
+        __structuredAttrs = false;
+
         preferLocalBuild = derivationArgs.preferLocalBuild or true;
         allowSubstitutes = derivationArgs.allowSubstitutes or false;
         passAsFile = [
diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index 433be3c7b103..3d4f1477c49a 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -277,18 +277,22 @@ let
           touch $out
         '';
 
-    # buildEnv's builder.pl reads all inputs from environment variables,
-    # which is incompatible with structuredAttrs (values go into a JSON file instead).
-    # This test documents the known failure so it can be tracked.
-    structuredAttrs-is-broken = pkgs.testers.testBuildFailure' {
-      drv = buildEnv {
-        name = "test-env-structuredAttrs";
-        paths = [ pkgs.hello ];
-        derivationArgs.__structuredAttrs = true;
-      };
-      expectedBuilderExitCode = 255; # Perl's `die` exits with code 255
-      expectedBuilderLogEntries = [ "malformed JSON string" ];
-    };
+    # buildEnv explicitly sets __structuredAttrs = false because builder.pl
+    # reads all inputs from environment variables. Verify the build succeeds
+    # even when derivationArgs tries to enable structuredAttrs.
+    structuredAttrs-overridden =
+      pkgs.runCommand "test-buildenv-structuredAttrs-overridden"
+        {
+          testEnv = buildEnv {
+            name = "test-env-structuredAttrs";
+            paths = [ pkgs.hello ];
+            derivationArgs.__structuredAttrs = true;
+          };
+        }
+        ''
+          test -x "$testEnv/bin/hello" || { echo "FAIL: hello not present after structuredAttrs override"; exit 1; }
+          touch $out
+        '';
 
     ignoreCollisions =
       pkgs.runCommand "test-buildenv-ignoreCollisions"
@@ -311,13 +315,38 @@ let
         '';
   };
 
+  # buildEnv's builder.pl reads all inputs from %ENV, which is
+  # fundamentally incompatible with __structuredAttrs = true.
+  # buildEnv explicitly forces __structuredAttrs = false.
+  tests-structuredAttrs = {
+    testStructuredAttrsExplicitlyFalse = {
+      expr =
+        (buildEnv {
+          name = "test-env";
+          paths = [ ];
+        }).__structuredAttrs;
+      expected = false;
+    };
+
+    testStructuredAttrsCantBeOverriddenViaDerivationArgs = {
+      expr =
+        (buildEnv {
+          name = "test-env";
+          paths = [ ];
+          derivationArgs.__structuredAttrs = true;
+        }).__structuredAttrs;
+      expected = false;
+    };
+  };
+
   tests =
     tests-name
     // tests-passthru-paths
     // tests-finalAttrs
     // tests-overrideAttrs
     // tests-passthru-merging
-    // tests-derivationArgs;
+    // tests-derivationArgs
+    // tests-structuredAttrs;
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
