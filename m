From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/tests: add guestPkgs for nixosTests usage on non-linux
Date: Wed, 12 Aug 2026 09:14:53 +0000
Message-ID: <551799.patch.86ae4f9e77a1@nixpkgs.nixlore.dev>
In-Reply-To: <551799@nixpkgs.nixlore.dev>
References: <551799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551799/commits/86ae4f9e77a1927cbd0b1ca0300e7e29de700549
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. macOS users can already run many NixOS VM tests.
This lets a few more non-VM-test-framework tests pass.
---
 nixos/tests/all-tests.nix | 33 +++++++++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 39134dfc4fd5..0ed460d78e77 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -99,13 +99,38 @@ let
     featureFlags.minimalModules = { };
   };
   evalMinimalConfig = module: nixosLib.evalModules { modules = [ module ]; };
+
+  /**
+    On platforms where NixOS does not run natively, nixosTests is still available
+    as a convenience for running VM tests. This makes them easier to use, and it
+    sidesteps the question of nested virtualisation.
+
+    `runTest` already includes similar logic as part of its [public] interface.
+
+    [public]: https://nixos.org/manual/nixos/stable/#sec-call-nixos-test-outside-nixos
+  */
+  guestPkgs =
+    if pkgs.stdenv.hostPlatform.isLinux then
+      pkgs
+    else
+      let
+        hostToGuest.aarch64-darwin = "aarch64-linux";
+        guestSystem =
+          hostToGuest.${pkgs.stdenv.hostPlatform.system}
+            or (throw "NixOS tests: don't know which Linux guest system to pair with host system ${pkgs.stdenv.hostPlatform.system}.");
+      in
+      import ../.. {
+        system = guestSystem;
+        inherit (pkgs) config overlays;
+      };
+
   evalSystem =
     module:
     import ../lib/eval-config.nix {
       system = null;
       modules = [
         ../modules/misc/nixpkgs/read-only.nix
-        { nixpkgs.pkgs = pkgs; }
+        { nixpkgs.pkgs = guestPkgs; }
         module
       ];
     };
@@ -614,7 +639,7 @@ in
     inherit runTest;
   };
   esphome = runTest ./esphome.nix;
-  etc = pkgs.callPackage ../modules/system/etc/test.nix { inherit evalMinimalConfig; };
+  etc = guestPkgs.callPackage ../modules/system/etc/test.nix { inherit evalMinimalConfig; };
   etcd = import ./etcd/default.nix { inherit pkgs runTest; };
   etebase-server = runTest ./etebase-server.nix;
   etesync-dav = runTest ./etesync-dav.nix;
@@ -1128,7 +1153,7 @@ in
   mobilizon = runTest ./mobilizon.nix;
   mod_perl = runTest ./mod_perl.nix;
   modular-service-etc = runTest ./modular-service-etc/test.nix;
-  modularService = pkgs.callPackage ../modules/system/service/systemd/test.nix {
+  modularService = guestPkgs.callPackage ../modules/system/service/systemd/test.nix {
     inherit evalSystem;
   };
   moduleStateRevisions = pkgs.callPackage ./moduleStateRevisions.nix { };
@@ -1772,11 +1797,11 @@ in
   system-services-compliance = recurseIntoAttrs (
     import ./system-services-compliance.nix {
       inherit
-        pkgs
         evalSystem
         runTest
         callTest
         ;
+      pkgs = guestPkgs;
     }
   );
   systemd = runTest ./systemd.nix;
