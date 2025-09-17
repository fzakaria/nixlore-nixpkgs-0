From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] rocksdb: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:30 +0000
Message-ID: <443874.patch.1b95ea00ed93@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/1b95ea00ed936e0af2f21dd7c1e0a96adcc04b3f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
index 76a2bec91d6f..2769c7f1eff4 100644
--- a/pkgs/by-name/ro/rocksdb/package.nix
+++ b/pkgs/by-name/ro/rocksdb/package.nix
@@ -9,7 +9,7 @@
   snappy,
   zlib,
   zstd,
-  windows,
+  windowsPackages,
   enableJemalloc ? false,
   jemalloc,
   enableLiburing ? stdenv.hostPlatform.isLinux,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optional enableJemalloc jemalloc
     ++ lib.optional enableLiburing liburing
-    ++ lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
+    ++ lib.optional stdenv.hostPlatform.isMinGW windowsPackages.pthreads;
 
   outputs = [
     "out"
