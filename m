From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redis: add assertion for malloc compat
Date: Sat, 28 Mar 2026 15:05:08 +0000
Message-ID: <504384.patch.558711eba01f@nixpkgs.nixlore.dev>
In-Reply-To: <504384@nixpkgs.nixlore.dev>
References: <504384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504384/commits/558711eba01f353141354adb198e5e1d7fc24094
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redis needs to be able to call `malloc_usable_size` which is
intentionally not available on some malloc implementations.

Exact error:
```
fatal allocator error: invalid malloc_usable_size from libhardened_malloc.so.
```

Related: https://github.com/redis/redis/issues/8531
---
 nixos/modules/services/databases/redis.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 0eab7103edda..7c3327d7fcef 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -507,7 +507,21 @@ in
 
   config = lib.mkIf (enabledServers != { }) {
 
-    assertions = lib.concatLists (
+    assertions = [
+      {
+        assertion =
+          !builtins.elem config.environment.memoryAllocator.provider [
+            "graphene-hardened"
+            "graphene-hardened-light"
+          ];
+        message = ''
+          Redis is incompatible with the "${config.environment.memoryAllocator.provider}"
+          memory allocator. Redis requires a working malloc_usable_size() which
+          this allocator does not support. Redis may crash on startup.
+        '';
+      }
+    ]
+    ++ lib.concatLists (
       lib.mapAttrsToList (name: conf: [
         {
           assertion = conf.requirePass != null -> conf.requirePassFile == null;
