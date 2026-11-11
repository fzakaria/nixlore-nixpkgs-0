From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: move tests outside of nixos tests into runCommand
Date: Wed, 11 Nov 2026 16:08:43 +0000
Message-ID: <586789.patch.518b302be692@nixpkgs.nixlore.dev>
In-Reply-To: <586789@nixpkgs.nixlore.dev>
References: <586789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586789/commits/518b302be692aab2696a291156fce1c2a9faf0aa
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/all-tests.nix        |  1 -
 nixos/tests/owi.nix              | 61 --------------------------------
 pkgs/by-name/ow/owi/package.nix  | 22 +++++++++---
 pkgs/by-name/ow/owi/test-fail.rs | 15 ++++++++
 pkgs/by-name/ow/owi/test-pass.rs | 16 +++++++++
 5 files changed, 49 insertions(+), 66 deletions(-)
 delete mode 100644 nixos/tests/owi.nix
 create mode 100644 pkgs/by-name/ow/owi/test-fail.rs
 create mode 100644 pkgs/by-name/ow/owi/test-pass.rs

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f9d855cc42f..548736eb1ba1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1415,7 +1415,6 @@ in
   osrm-backend = runTest ./osrm-backend.nix;
   outline = runTest ./outline.nix;
   overlayfs = runTest ./overlayfs.nix;
-  owi = runTest ./owi.nix;
   owncast = runTest ./owncast.nix;
   oxidized = handleTest ./oxidized.nix { };
   oxwm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./oxwm.nix;
diff --git a/nixos/tests/owi.nix b/nixos/tests/owi.nix
deleted file mode 100644
index 68945f721582..000000000000
--- a/nixos/tests/owi.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  pkgs,
-  ...
-}:
-{
-  name = "owi";
-
-  meta.maintainers = with lib.maintainers; [ ethancedwards8 ];
-
-  containers.machine = {
-    environment.systemPackages = with pkgs; [ owi ];
-
-    environment.etc."owipass.rs".source = pkgs.writeText "owi.rs" ''
-      use owi_sym::Symbolic;
-
-      fn mean_one(x: i32, y: i32) -> i32 {
-          (x + y)/2
-      }
-
-      fn mean_two(x: i32, y: i32) -> i32 {
-          (y + x)/2
-      }
-
-      fn main() {
-          let x = i32::symbol();
-          let y = i32::symbol();
-          // proving the commutative property of addition!
-          owi_sym::assert(mean_one(x, y) == mean_two(x, y))
-      }
-    '';
-
-    environment.etc."owifail.rs".source = pkgs.writeText "owi.rs" ''
-      use owi_sym::Symbolic;
-
-      fn mean_wrong(x: i32, y: i32) -> i32 {
-          (x + y) / 2
-      }
-
-      fn mean_correct(x: i32, y: i32) -> i32 {
-          (x & y) + ((x ^ y) >> 1)
-      }
-
-      fn main() {
-          let x = i32::symbol();
-          let y = i32::symbol();
-          owi_sym::assert(mean_wrong(x, y) == mean_correct(x, y))
-      }
-    '';
-  };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      start_all()
-
-      # testing
-      machine.succeed("owi rust --fail-on-assertion-only /etc/owipass.rs")
-      machine.fail("owi rust --fail-on-assertion-only /etc/owifail.rs")
-    '';
-}
diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 486145d4f6d0..b8179936c51d 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -7,13 +7,13 @@
   zig,
   makeWrapper,
   unstableGitUpdater,
-  nixosTests,
+  runCommand,
 }:
 
 let
   ocamlPackages = ocaml-ng.ocamlPackages_5_4;
 in
-ocamlPackages.buildDunePackage {
+ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "owi";
   version = "0.2-unstable-2026-05-22";
 
@@ -79,7 +79,21 @@ ocamlPackages.buildDunePackage {
 
   passthru = {
     updateScript = unstableGitUpdater { };
-    tests = { inherit (nixosTests) owi; };
+    tests.rust =
+      runCommand "owi-test-rust"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          owi rust --fail-on-assertion-only ${./test-pass.rs}
+
+          if owi rust --fail-on-assertion-only ${./test-fail.rs}; then
+            echo "owi did not find the assertion failure in test-fail.rs" >&2
+            exit 1
+          fi
+
+          touch $out
+        '';
   };
 
   meta = {
@@ -95,4 +109,4 @@ ocamlPackages.buildDunePackage {
     mainProgram = "owi";
     badPlatforms = lib.platforms.darwin;
   };
-}
+})
diff --git a/pkgs/by-name/ow/owi/test-fail.rs b/pkgs/by-name/ow/owi/test-fail.rs
new file mode 100644
index 000000000000..a71358664f09
--- /dev/null
+++ b/pkgs/by-name/ow/owi/test-fail.rs
@@ -0,0 +1,15 @@
+use owi_sym::Symbolic;
+
+fn mean_wrong(x: i32, y: i32) -> i32 {
+    (x + y) / 2
+}
+
+fn mean_correct(x: i32, y: i32) -> i32 {
+    (x & y) + ((x ^ y) >> 1)
+}
+
+fn main() {
+    let x = i32::symbol();
+    let y = i32::symbol();
+    owi_sym::assert(mean_wrong(x, y) == mean_correct(x, y))
+}
diff --git a/pkgs/by-name/ow/owi/test-pass.rs b/pkgs/by-name/ow/owi/test-pass.rs
new file mode 100644
index 000000000000..5321c4474541
--- /dev/null
+++ b/pkgs/by-name/ow/owi/test-pass.rs
@@ -0,0 +1,16 @@
+use owi_sym::Symbolic;
+
+fn mean_one(x: i32, y: i32) -> i32 {
+    (x + y)/2
+}
+
+fn mean_two(x: i32, y: i32) -> i32 {
+    (y + x)/2
+}
+
+fn main() {
+    let x = i32::symbol();
+    let y = i32::symbol();
+    // proving the commutative property of addition!
+    owi_sym::assert(mean_one(x, y) == mean_two(x, y))
+}
