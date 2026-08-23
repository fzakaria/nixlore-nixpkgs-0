From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.redis: migrate to runTest
Date: Sun, 23 Aug 2026 04:41:47 +0000
Message-ID: <555612.patch.e2c0ba929b2a@nixpkgs.nixlore.dev>
In-Reply-To: <555612@nixpkgs.nixlore.dev>
References: <555612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555612/commits/e2c0ba929b2a3e6dc327d1ba3dcd387d9542add1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/all-tests.nix |  5 ++++-
 nixos/tests/redis.nix     | 11 ++++-------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 077989af66f8..eca1fa01e28f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1501,7 +1501,10 @@ in
   readeck = runTest ./readeck.nix;
   realm = runTest ./realm.nix;
   rebuilderd = runTest ./rebuilderd.nix;
-  redis = handleTest ./redis.nix { };
+  redis = import ./redis.nix {
+    inherit pkgs runTest;
+    inherit (pkgs) lib;
+  };
   redlib = runTest ./redlib.nix;
   redmine = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./redmine.nix { };
   refind = runTest ./refind.nix;
diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
index 4ff35a509145..a7ac035bfb7f 100644
--- a/nixos/tests/redis.nix
+++ b/nixos/tests/redis.nix
@@ -1,12 +1,9 @@
 {
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../../.. { inherit system config; },
-
-  lib ? pkgs.lib,
+  pkgs,
+  lib,
+  runTest,
 }:
 let
-  makeTest = import ./make-test-python.nix;
   mkTestName =
     pkg: "${pkg.pname}_${builtins.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor pkg.version)}";
   redisPackages = {
@@ -17,7 +14,7 @@ let
       package,
       name ? mkTestName package,
     }:
-    makeTest {
+    runTest {
       inherit name;
       meta.maintainers = lib.teams.redis.members;
 
