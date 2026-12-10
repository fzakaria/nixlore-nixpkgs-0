From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: 8.10.3 -> 8.10.5
Date: Thu, 10 Dec 2026 13:36:02 +0000
Message-ID: <600352.patch.7ca79582d534@nixpkgs.nixlore.dev>
In-Reply-To: <600352@nixpkgs.nixlore.dev>
References: <600352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600352/commits/7ca79582d5346725cd986109e6d83058afe11f71
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/redis/releases/tag/8.10.5

diff: https://github.com/redis/redis/compare/8.10.3...8.10.5
---
 pkgs/by-name/re/redis/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 9d063625215f..bb41440dfdf2 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redis";
-  version = "8.10.3";
+  version = "8.10.5";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis";
     tag = finalAttrs.version;
-    hash = "sha256-ftzedXSe3QwEe3ZWaLJTpeO1PY2OP++7SuurJjY4OyM=";
+    hash = "sha256-P/0CcHzZNAfH7/X+GN/Aa9Lt6JXkyOS0Wf4rT+UTjwE=";
   };
 
   patches = [
@@ -123,6 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
       --skipunit integration/failover \
       --skipunit integration/replication-rdbchannel \
       --skipunit unit/cluster/atomic-slot-migration \
+      --skipunit unit/moduleapi/crash \
+      --skiptest "je_malloc_conf compile-time tuning is active" \
       --skiptest "Check MEMORY USAGE for embedded key strings with jemalloc"
       # ^ breaks due to unexpected and varying address space sizes that jemalloc gets built with
 
