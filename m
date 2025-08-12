From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] tests.buildenv: test passthru.paths injection
Date: Tue, 12 Aug 2025 00:20:46 +0000
Message-ID: <432957.patch.150cd2ae3299@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/150cd2ae3299c370b83583977059fb5e33212a6d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildEnv stashes `paths` into `passthru.paths` (rather than passing it directly as a derivation attribute) to prevent unexpected string context pollution. Verify that:
- paths are accessible via passthru.paths
- passthru.paths can be overridden with overrideAttrs
---
 pkgs/test/buildenv.nix | 31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index ff025d0370df..9629e3a2ab37 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -38,7 +38,36 @@ let
     testMissingNameThrows = testingThrow (buildEnv { paths = [ ]; }).drvPath;
   };
 
-  tests = tests-name;
+  tests-passthru-paths = {
+    testPathsInPassthru = {
+      expr =
+        let
+          env = buildEnv {
+            name = "test-env";
+            paths = [ pkgs.hello ];
+          };
+        in
+        builtins.length env.paths > 0;
+      expected = true;
+    };
+
+    testPassthruPathsOverridable = {
+      expr =
+        let
+          env = buildEnv {
+            name = "test-env";
+            paths = [ pkgs.hello ];
+          };
+          overridden = env.overrideAttrs {
+            passthru.paths = [ pkgs.figlet ];
+          };
+        in
+        builtins.length overridden.paths == 1;
+      expected = true;
+    };
+  };
+
+  tests = tests-name // tests-passthru-paths;
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
