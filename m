From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/tests/systems: compare lib.platforms exactly against the generator
Date: Sun, 09 Aug 2026 18:46:56 +0000
Message-ID: <550871.patch.11e8e9fc8c8c@nixpkgs.nixlore.dev>
In-Reply-To: <550871@nixpkgs.nixlore.dev>
References: <550871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550871/commits/11e8e9fc8c8ceb117109276b58dda0271bdaf50d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/systems.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 5ade83b53a00..b1d3bc926d71 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -43,19 +43,14 @@ lib.runTests (
   # just add it to the list of all systems in platforms/generate.nix, and then
   # regenerate the data.
   #
-  # This test just enforces that generating the doubles fresh gives the same
-  # result as the preprocessed doubles.
-  (
-    let
-      generatedPlatforms = import ../platforms/generate.nix { inherit lib; };
-    in
-    lib.mapAttrs' (name: generatedPlatform: {
-      name = "test" + name;
-      value = mseteq lib.platforms.${name} generatedPlatform;
-    }) generatedPlatforms
-  )
+  {
+    # The test below enforces that generating the platforms fresh gives exactly
+    # the preprocessed platforms.
+    test_platforms_match_generated = {
+      expr = lib.platforms;
+      expected = import ../platforms/generate.nix { inherit lib; };
+    };
 
-  // {
     test_equals_example_x86_64-linux = {
       expr = lib.systems.equals (lib.systems.elaborate "x86_64-linux") (
         lib.systems.elaborate "x86_64-linux"
