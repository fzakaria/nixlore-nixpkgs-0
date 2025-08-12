From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] tests.buildenv: test overrideAttrs
Date: Tue, 12 Aug 2025 00:20:48 +0000
Message-ID: <432957.patch.fc93a9056340@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/fc93a905634029d1c8cf87b6ee0f3f3b2beb377d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verify that overrideAttrs on a buildEnv result:

- Can modify passthru attributes
- Preserves the derivation name
- Produces a different derivation when a build-affecting attribute (postBuild) is changed
---
 pkgs/test/buildenv.nix | 38 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index cbbe605748d9..af7a64ca2ca8 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -82,7 +82,43 @@ let
     };
   };
 
-  tests = tests-name // tests-passthru-paths // tests-finalAttrs;
+  tests-overrideAttrs =
+    let
+      base = buildEnv {
+        name = "test-env";
+        paths = [ pkgs.hello ];
+        passthru.custom = "original";
+      };
+      overridden = base.overrideAttrs (
+        finalAttrs: prev: {
+          passthru = prev.passthru // {
+            custom = "modified";
+          };
+        }
+      );
+    in
+    {
+      testOverrideAttrsChangesPassthru = {
+        expr = overridden.custom;
+        expected = "modified";
+      };
+
+      testOverrideAttrsPreservesName = {
+        expr = overridden.name;
+        expected = "test-env";
+      };
+
+      testOverrideAttrsAffectsDrv = {
+        expr =
+          let
+            withPostBuild = base.overrideAttrs { postBuild = "echo overridden"; };
+          in
+          base.drvPath != withPostBuild.drvPath;
+        expected = true;
+      };
+    };
+
+  tests = tests-name // tests-passthru-paths // tests-finalAttrs // tests-overrideAttrs;
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
