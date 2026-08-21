From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] redisinsight: 3.6.0 -> 3.8.0
Date: Fri, 21 Aug 2026 16:55:28 +0000
Message-ID: <555140.patch.4b22b50e8f60@nixpkgs.nixlore.dev>
In-Reply-To: <555140@nixpkgs.nixlore.dev>
References: <555140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555140/commits/4b22b50e8f608d9d2bbedd359622e574ed08b85b
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/RedisInsight/releases/tag/3.8.0

diff: https://github.com/redis/RedisInsight/compare/3.6.0...3.8.0
(cherry picked from commit 2b85c4eceb5b0c0e04ca82bc432f8ee6cb7ea329)
---
 pkgs/by-name/re/redisinsight/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index 4004cb204bb5..3ebe00915933 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -9,7 +9,7 @@
   copyDesktopItems,
   dart-sass,
   makeWrapper,
-  nodejs-slim_24,
+  nodejs-slim_26,
   pkg-config,
   yarnConfigHook,
 
@@ -20,17 +20,17 @@
 
 let
   electron = electron_43;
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
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   baseOfflineCache = fetchYarnDeps {
     name = "redisinsight-${finalAttrs.version}-base-offline-cache";
     inherit (finalAttrs) src patches;
-    hash = "sha256-lfCasq3C0jD4wNpguxSOxwrR0Sx3ZfwK95Ib31TShSQ=";
+    hash = "sha256-GRAelr2czhPzje/4cwGLk7WiQqPJQpt+31Lk9Sbk1+U=";
   };
 
   innerOfflineCache = fetchYarnDeps {
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "redisinsight-${finalAttrs.version}-api-offline-cache";
     inherit (finalAttrs) src patches;
     postPatch = "cd redisinsight/api";
-    hash = "sha256-8u4igcegknwydNsVLcPv6E5/uwQJpwNWhIpCujfoXqk=";
+    hash = "sha256-GyJVXgU7vBes8JD4OCsxtbS9d0LRXH4hrQwBqxid1wQ=";
   };
 
   nativeBuildInputs = [
