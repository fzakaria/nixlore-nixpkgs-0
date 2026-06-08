From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] various: adopt packages by redis team
Date: Mon, 08 Jun 2026 17:49:07 +0000
Message-ID: <529607.patch.97b8f1797332@nixpkgs.nixlore.dev>
In-Reply-To: <529607@nixpkgs.nixlore.dev>
References: <529607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529607/commits/97b8f17973321f9dc3c87d65b6774337389df1dc
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/redis.nix           | 2 ++
 nixos/tests/redis.nix                                | 6 +-----
 pkgs/by-name/hi/hiredis/package.nix                  | 2 +-
 pkgs/by-name/me/memtier-benchmark/package.nix        | 6 ++----
 pkgs/by-name/re/redis/package.nix                    | 2 +-
 pkgs/by-name/re/redisTestHook/package.nix            | 5 ++++-
 pkgs/by-name/re/redisinsight/package.nix             | 1 +
 pkgs/by-name/ri/riot-redis/package.nix               | 1 +
 pkgs/by-name/va/valkey/package.nix                   | 4 +---
 pkgs/development/python-modules/hiredis/default.nix  | 2 +-
 pkgs/development/python-modules/redis-om/default.nix | 1 +
 pkgs/development/python-modules/redis/default.nix    | 1 +
 pkgs/development/python-modules/redisvl/default.nix  | 6 ++----
 13 files changed, 19 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index b735ffd79e70..0eab7103edda 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -30,6 +30,8 @@ let
 
 in
 {
+  meta.teams = [ lib.teams.redis ];
+
   imports = [
     (lib.mkRemovedOptionModule [
       "services"
diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
index f878509bce35..4ff35a509145 100644
--- a/nixos/tests/redis.nix
+++ b/nixos/tests/redis.nix
@@ -19,11 +19,7 @@ let
     }:
     makeTest {
       inherit name;
-      meta.maintainers = [
-        lib.maintainers.das_j
-        lib.maintainers.flokli
-        lib.maintainers.helsinki-Jo
-      ];
+      meta.maintainers = lib.teams.redis.members;
 
       nodes = {
         machine =
diff --git a/pkgs/by-name/hi/hiredis/package.nix b/pkgs/by-name/hi/hiredis/package.nix
index db1dcc4c5618..77033747eb46 100644
--- a/pkgs/by-name/hi/hiredis/package.nix
+++ b/pkgs/by-name/hi/hiredis/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/redis/hiredis";
     description = "Minimalistic C client for Redis >= 1.2";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ hythera ];
     platforms = lib.platforms.all;
+    teams = [ lib.teams.redis ];
   };
 })
diff --git a/pkgs/by-name/me/memtier-benchmark/package.nix b/pkgs/by-name/me/memtier-benchmark/package.nix
index e37df1419c59..86ac0e598f60 100644
--- a/pkgs/by-name/me/memtier-benchmark/package.nix
+++ b/pkgs/by-name/me/memtier-benchmark/package.nix
@@ -37,10 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/redis/memtier_benchmark";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      hythera
-    ];
+    maintainers = with lib.maintainers; [ thoughtpolice ];
     mainProgram = "memtier_benchmark";
+    teams = [ lib.teams.redis ];
   };
 })
diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index c20608d23d3d..98057ad86d3a 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.all;
     changelog = "https://github.com/redis/redis/releases/tag/${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ hythera ];
     mainProgram = "redis-cli";
+    teams = [ lib.teams.redis ];
   };
 })
diff --git a/pkgs/by-name/re/redisTestHook/package.nix b/pkgs/by-name/re/redisTestHook/package.nix
index f9209bf9d080..4462fc78aff0 100644
--- a/pkgs/by-name/re/redisTestHook/package.nix
+++ b/pkgs/by-name/re/redisTestHook/package.nix
@@ -16,5 +16,8 @@ makeSetupHook {
     simple = callPackage ./test.nix { };
     python3-valkey = python3Packages.valkey;
   };
-  meta.license = lib.licenses.mit;
+  meta = {
+    license = lib.licenses.mit;
+    teams = [ lib.teams.redis ];
+  };
 } ./redis-test-hook.sh
diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index 68167e401eb8..4e98d8b8f85b 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -177,5 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
       tomasajt
     ];
     platforms = lib.platforms.linux;
+    teams = [ lib.teams.redis ];
   };
 })
diff --git a/pkgs/by-name/ri/riot-redis/package.nix b/pkgs/by-name/ri/riot-redis/package.nix
index 3a5c3dbfdc4f..221237b60d78 100644
--- a/pkgs/by-name/ri/riot-redis/package.nix
+++ b/pkgs/by-name/ri/riot-redis/package.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     maintainers = with lib.maintainers; [ wesnel ];
+    teams = [ lib.teams.redis ];
   };
 })
diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index 5898430b732d..81a40f68bf21 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -117,9 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High-performance data structure server that primarily serves key/value workloads";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      debtquity
-    ];
+    teams = [ lib.teams.redis ];
     changelog = "https://github.com/valkey-io/valkey/releases/tag/${finalAttrs.version}";
     mainProgram = "valkey-cli";
   };
diff --git a/pkgs/development/python-modules/hiredis/default.nix b/pkgs/development/python-modules/hiredis/default.nix
index b83ac28068a4..47181669215b 100644
--- a/pkgs/development/python-modules/hiredis/default.nix
+++ b/pkgs/development/python-modules/hiredis/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/redis/hiredis-py";
     changelog = "https://github.com/redis/hiredis-py/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ hythera ];
+    teams = [ lib.teams.redis ];
   };
 })
diff --git a/pkgs/development/python-modules/redis-om/default.nix b/pkgs/development/python-modules/redis-om/default.nix
index e290fae8f5ec..5937f8d8faa6 100644
--- a/pkgs/development/python-modules/redis-om/default.nix
+++ b/pkgs/development/python-modules/redis-om/default.nix
@@ -87,5 +87,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/redis/redis-om-python/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
+    teams = [ lib.teams.redis ];
   };
 }
diff --git a/pkgs/development/python-modules/redis/default.nix b/pkgs/development/python-modules/redis/default.nix
index 66f7a75717a5..2602e0f0e3e1 100644
--- a/pkgs/development/python-modules/redis/default.nix
+++ b/pkgs/development/python-modules/redis/default.nix
@@ -73,5 +73,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/redis/redis-py/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.dotlambda ];
+    teams = [ lib.teams.redis ];
   };
 }
diff --git a/pkgs/development/python-modules/redisvl/default.nix b/pkgs/development/python-modules/redisvl/default.nix
index 8954d672b771..05897866f9bf 100644
--- a/pkgs/development/python-modules/redisvl/default.nix
+++ b/pkgs/development/python-modules/redisvl/default.nix
@@ -49,9 +49,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/redis/redis-vl-python/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "rvl";
-    maintainers = with lib.maintainers; [
-      codgician
-      hythera
-    ];
+    maintainers = with lib.maintainers; [ codgician ];
+    teams = [ lib.teams.redis ];
   };
 })
