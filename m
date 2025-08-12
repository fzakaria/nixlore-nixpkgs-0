From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] tests.buildenv: test derivationArgs forwarding
Date: Tue, 12 Aug 2025 00:20:50 +0000
Message-ID: <432957.patch.83669e31a201@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/83669e31a201c95d34f16d85d26e39c6d15c5cfd
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verify that:
- derivationArgs attributes reach the underlying mkDerivation (tested via allowSubstitutes overriding the default false)
- The backward-compat layer for top-level nativeBuildInputs still works (these are forwarded through compatArgs)
---
 pkgs/test/buildenv.nix | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index 35b9d18162f0..cc0d9b3e128f 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -159,12 +159,43 @@ let
       };
     };
 
+  tests-derivationArgs =
+    let
+      env = buildEnv {
+        name = "test-env";
+        paths = [ ];
+        derivationArgs.allowSubstitutes = true;
+      };
+    in
+    {
+      # derivationArgs.allowSubstitutes overrides the default (false)
+      testDerivationArgsForwarded = {
+        expr = env.allowSubstitutes;
+        expected = true;
+      };
+
+      # Backward compat: top-level nativeBuildInputs still works
+      testCompatNativeBuildInputs = {
+        expr =
+          let
+            env' = buildEnv {
+              name = "test-env";
+              paths = [ ];
+              nativeBuildInputs = [ pkgs.hello ];
+            };
+          in
+          builtins.length env'.nativeBuildInputs > 0;
+        expected = true;
+      };
+    };
+
   tests =
     tests-name
     // tests-passthru-paths
     // tests-finalAttrs
     // tests-overrideAttrs
-    // tests-passthru-merging;
+    // tests-passthru-merging
+    // tests-derivationArgs;
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
