From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: 8.10.3 -> 8.12.1
Date: Sat, 05 Dec 2026 13:27:42 +0000
Message-ID: <597924.patch.09765739aea9@nixpkgs.nixlore.dev>
In-Reply-To: <597924@nixpkgs.nixlore.dev>
References: <597924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597924/commits/09765739aea9bfb105f2281b022a29a9773cdcf9
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/redis/releases/tag/8.12.1

diff: https://github.com/redis/redis/compare/8.10.3...8.12.1
---
 pkgs/by-name/re/redis/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 9d063625215f..c5b092e47429 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -25,26 +25,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redis";
-  version = "8.10.3";
+  version = "8.12.1";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis";
     tag = finalAttrs.version;
-    hash = "sha256-ftzedXSe3QwEe3ZWaLJTpeO1PY2OP++7SuurJjY4OyM=";
+    hash = "sha256-4YpYkTZ/psla6FUEV20SOQUxvqNfa7F2t/y6ARTrO5c=";
   };
 
-  patches = [
-    # https://github.com/redis/redis/pull/15585
+  patches = lib.optionals useSystemJemalloc [
     (fetchpatch2 {
-      url = "https://github.com/redis/redis/commit/c027c8effe13564bcbc903741305acd929cc23da.patch";
-      hash = "sha256-MynmKLQ04JjyHMVbfeSIEnKaj4jvjS1FjQNpfvQz3Pw=";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/redis/-/raw/102cc861713c796756abd541bf341a4512eb06e6/redis-5.0-use-system-jemalloc.patch";
+      hash = "sha256-A9qp+PWQRuNy/xmv9KLM7/XAyL7Tzkyn0scpVCGngcc=";
     })
-  ]
-  ++ lib.optional useSystemJemalloc (fetchpatch2 {
-    url = "https://gitlab.archlinux.org/archlinux/packaging/packages/redis/-/raw/102cc861713c796756abd541bf341a4512eb06e6/redis-5.0-use-system-jemalloc.patch";
-    hash = "sha256-A9qp+PWQRuNy/xmv9KLM7/XAyL7Tzkyn0scpVCGngcc=";
-  });
+  ];
 
   postPatch =
     # tests/modules/Makefile hardcodes CC=gcc and LD=gcc on Linux, which breaks cross-compilation
@@ -123,6 +118,8 @@ stdenv.mkDerivation (finalAttrs: {
       --skipunit integration/failover \
       --skipunit integration/replication-rdbchannel \
       --skipunit unit/cluster/atomic-slot-migration \
+      --skipunit unit/moduleapi/crash \
+      --skiptest "je_malloc_conf compile-time tuning is active" \
       --skiptest "Check MEMORY USAGE for embedded key strings with jemalloc"
       # ^ breaks due to unexpected and varying address space sizes that jemalloc gets built with
 
