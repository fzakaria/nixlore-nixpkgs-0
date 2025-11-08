From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib.extendDerivation: Support per-output meta
Date: Sat, 08 Nov 2025 15:15:30 +0000
Message-ID: <459780.patch.a0db04aef2f7@nixpkgs.nixlore.dev>
In-Reply-To: <459780@nixpkgs.nixlore.dev>
References: <459780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459780/commits/a0db04aef2f73994a9395942498c89c03c495ac3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix |  6 ++++++
 lib/tests/misc.nix    | 25 +++++++++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 6159ce8ea27a..0f526f0b7a56 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -412,6 +412,9 @@ rec {
               assert condition;
               drv.${outputName}.outPath;
           }
+          // optionalAttrs (passthru ? meta) {
+            meta = commonAttrs.meta // passthru.meta.outputs.${outputName} or { };
+          }
           //
             # TODO: give the derivation control over the outputs.
             #       `overrideAttrs` may not be the only attribute that needs
@@ -432,6 +435,9 @@ rec {
       outPath =
         assert condition;
         drv.outPath;
+    }
+    // optionalAttrs (passthru ? meta) {
+      meta = commonAttrs.meta // passthru.meta.outputs.${drv.outputName or "out"} or { };
     };
 
   /**
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index c85c5a316b1f..ad550e65b9a2 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -169,6 +169,18 @@ runTests {
           version = "1.0";
           meta = {
             description = "Fake derivation that's an input for the unit test";
+            longDescription = "The default long description.";
+            outputs = {
+              out = {
+                # Maybe use a more detailed type from https://github.com/NixOS/nixpkgs/pull/459543
+                type = "program";
+                mainProgram = "examplectl";
+              };
+              lib = {
+                type = "library";
+                longDescription = "A library for computation tree logic.";
+              };
+            };
           };
         };
         drv = derivation {
@@ -209,11 +221,24 @@ runTests {
             "lib"
           ];
         assert p.meta.description == "Fake derivation that's an input for the unit test";
+
+        # `meta` output inheriting logic
+        assert p.outputName == "out" -> p.meta.type == "program";
+        assert p.outputName == "lib" -> p.meta.type == "library";
+        assert p.outputName == "out" -> p.meta.mainProgram == "examplectl";
+        assert p.outputName == "lib" -> !p.meta ? mainProgram;
+
+        assert p.outputName == "out" -> p.meta.longDescription == "The default long description.";
+        assert p.outputName == "lib" -> p.meta.longDescription == "A library for computation tree logic.";
+        assert p.outputName == "out" -> p.meta.mainProgram == "examplectl";
+        assert p.outputName == "lib" -> !p.meta ? mainProgram;
+
         true
       );
 
       assert lib.strings.hasSuffix "example-1.0" example.outPath;
       assert lib.strings.hasSuffix "example-1.0-lib" example.lib.outPath;
+      # Significant: this "activates" the `p.outputName == "out" ->` implications in the assertions above.
       assert example.outputName == "out";
       assert example ? outputSpecified == false;
 
