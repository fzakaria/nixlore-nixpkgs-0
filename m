From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redisinsight: 3.6.0 -> 3.8.0
Date: Sun, 16 Aug 2026 21:10:04 +0000
Message-ID: <553443.patch.2b85c4eceb5b@nixpkgs.nixlore.dev>
In-Reply-To: <553443@nixpkgs.nixlore.dev>
References: <553443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553443/commits/2b85c4eceb5b0c0e04ca82bc432f8ee6cb7ea329
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/RedisInsight/releases/tag/3.8.0

diff: https://github.com/redis/RedisInsight/compare/3.6.0...3.8.0
---
 pkgs/by-name/re/redisinsight/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index 3ae1673715a4..a725988fd152 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -10,7 +10,7 @@
   copyDesktopItems,
   dart-sass,
   makeWrapper,
-  nodejs-slim_24,
+  nodejs-slim_26,
   pkg-config,
   yarnConfigHook,
 
@@ -21,17 +21,17 @@
 
 let
   electron = electron_41;
-  nodejs = nodejs-slim_24;
+  nodejs = nodejs-slim_26;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "redisinsight";
-  version = "3.6.0";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "RedisInsight";
     rev = finalAttrs.version;
-    hash = "sha256-YnBy++KshDVNw3p1gf7gHydQyyh03fkSULhnZsqZMxs=";
+    hash = "sha256-BxK+b2gQQZaURKjnxO3L7imojkA5eiYR6Ld8lM0SafM=";
   };
 
   patches = [
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   baseOfflineCache = fetchYarnDeps {
     name = "redisinsight-${finalAttrs.version}-base-offline-cache";
     inherit (finalAttrs) src patches;
-    hash = "sha256-lfCasq3C0jD4wNpguxSOxwrR0Sx3ZfwK95Ib31TShSQ=";
+    hash = "sha256-GRAelr2czhPzje/4cwGLk7WiQqPJQpt+31Lk9Sbk1+U=";
   };
 
   innerOfflineCache = fetchYarnDeps {
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "redisinsight-${finalAttrs.version}-api-offline-cache";
     inherit (finalAttrs) src patches;
     postPatch = "cd redisinsight/api";
-    hash = "sha256-8u4igcegknwydNsVLcPv6E5/uwQJpwNWhIpCujfoXqk=";
+    hash = "sha256-GyJVXgU7vBes8JD4OCsxtbS9d0LRXH4hrQwBqxid1wQ=";
   };
 
   nativeBuildInputs = [
