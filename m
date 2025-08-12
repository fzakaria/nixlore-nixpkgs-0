From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] tests.buildenv: test name/pname/version handling
Date: Tue, 12 Aug 2025 00:20:37 +0000
Message-ID: <432957.patch.cf7ebfa6ae07@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/cf7ebfa6ae07f9f85476db53522679c16b904750
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verify that:
- `name` argument is used directly as the derivation name
- `pname` + `version` composes into the derivation name
- Omitting all three triggers the buildEnv-specific assertion

The assertion test uses `builtins.tryEval` + `builtins.seq` to force evaluation of .drvPath and confirm it throws.
---
 pkgs/test/buildenv.nix | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index 855578e2ae7d..ff025d0370df 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -15,7 +15,30 @@ let
     };
   };
 
-  tests = { };
+  tests-name = {
+    testNameFromNameArg = {
+      expr =
+        (buildEnv {
+          name = "test-env";
+          paths = [ ];
+        }).name;
+      expected = "test-env";
+    };
+
+    testNameFromPnameVersion = {
+      expr =
+        (buildEnv {
+          pname = "test-env";
+          version = "1.0";
+          paths = [ ];
+        }).name;
+      expected = "test-env-1.0";
+    };
+
+    testMissingNameThrows = testingThrow (buildEnv { paths = [ ]; }).drvPath;
+  };
+
+  tests = tests-name;
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
