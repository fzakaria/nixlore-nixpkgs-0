From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] tests.buildenv: test passthru merging
Date: Tue, 12 Aug 2025 00:20:49 +0000
Message-ID: <432957.patch.dbf1fa96d84f@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/dbf1fa96d84f0f0414eac45228b3cb9eb07dfc48
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildEnv merges passthru from three sources:
  `{ inherit paths; } // derivationArgs.passthru // passthru`

Verify that:
- Auto-injected paths are present in passthru
- derivationArgs.passthru attributes are preserved
- Direct passthru attributes are preserved
- Direct passthru takes precedence over derivationArgs.passthru
---
 pkgs/test/buildenv.nix | 48 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index af7a64ca2ca8..35b9d18162f0 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -118,7 +118,53 @@ let
       };
     };
 
-  tests = tests-name // tests-passthru-paths // tests-finalAttrs // tests-overrideAttrs;
+  tests-passthru-merging =
+    let
+      env = buildEnv {
+        name = "test-env";
+        paths = [ pkgs.hello ];
+        derivationArgs.passthru.fromDerivationArgs = "a";
+        passthru.fromPassthru = "b";
+      };
+    in
+    {
+      testPassthruMergingAutoPathsPresent = {
+        expr = env ? paths;
+        expected = true;
+      };
+
+      testPassthruMergingDerivationArgs = {
+        expr = env.fromDerivationArgs;
+        expected = "a";
+      };
+
+      testPassthruMergingDirectPassthru = {
+        expr = env.fromPassthru;
+        expected = "b";
+      };
+
+      # Direct passthru takes precedence over derivationArgs.passthru
+      testPassthruMergingPrecedence = {
+        expr =
+          let
+            env' = buildEnv {
+              name = "test-env";
+              paths = [ ];
+              derivationArgs.passthru.key = "from-derivationArgs";
+              passthru.key = "from-passthru";
+            };
+          in
+          env'.key;
+        expected = "from-passthru";
+      };
+    };
+
+  tests =
+    tests-name
+    // tests-passthru-paths
+    // tests-finalAttrs
+    // tests-overrideAttrs
+    // tests-passthru-merging;
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
