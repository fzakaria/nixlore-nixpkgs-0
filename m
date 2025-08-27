From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] valkey: add nixosTest
Date: Wed, 27 Aug 2025 11:02:56 +0000
Message-ID: <437478.patch.ae683fd6941a@nixpkgs.nixlore.dev>
In-Reply-To: <437478@nixpkgs.nixlore.dev>
References: <437478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437478/commits/ae683fd6941a72816bbe2a230dfa23c6d0366563
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/redis.nix              | 2 +-
 pkgs/by-name/va/valkey/package.nix | 6 +++++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
index f4647ddba10f..92bef165cdaf 100644
--- a/nixos/tests/redis.nix
+++ b/nixos/tests/redis.nix
@@ -10,7 +10,7 @@ let
   mkTestName =
     pkg: "${pkg.pname}_${builtins.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor pkg.version)}";
   redisPackages = {
-    inherit (pkgs) redis keydb;
+    inherit (pkgs) redis keydb valkey;
   };
   makeRedisTest =
     {
diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index acc7547ca229..292edf71bebe 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -6,6 +6,7 @@
   lua,
   jemalloc,
   pkg-config,
+  nixosTests,
   tcl,
   which,
   ps,
@@ -116,7 +117,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
-  passthru.serverBin = "valkey-server";
+  passthru = {
+    tests.redis = nixosTests.redis;
+    serverBin = "valkey-server";
+  };
 
   meta = with lib; {
     homepage = "https://valkey.io/";
