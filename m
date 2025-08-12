From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] tests.buildenv: test finalAttrs self-reference
Date: Tue, 12 Aug 2025 00:20:47 +0000
Message-ID: <432957.patch.effd58ab3e1f@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/effd58ab3e1f0c55f4595d5912c5214aeb2f65cf
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the core new capability of the PR: `buildEnv` now accepts a function `(finalAttrs: { ... })` enabling self-referencing attributes.

Verify that finalAttrs.name is accessible from within the argument function.
---
 pkgs/test/buildenv.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index 9629e3a2ab37..cbbe605748d9 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -67,7 +67,22 @@ let
     };
   };
 
-  tests = tests-name // tests-passthru-paths;
+  tests-finalAttrs = {
+    testFinalAttrsSelfReference = {
+      expr =
+        let
+          env = buildEnv (finalAttrs: {
+            name = "test-env";
+            paths = [ ];
+            passthru.description = "An env named ${finalAttrs.name}";
+          });
+        in
+        env.description;
+      expected = "An env named test-env";
+    };
+  };
+
+  tests = tests-name // tests-passthru-paths // tests-finalAttrs;
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
