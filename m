From: "Achraf Elghinoussi" <achraf@lubab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rocksdb_11_8: init 11.8.1
Date: Mon, 19 Oct 2026 15:17:13 +0000
Message-ID: <576026.patch.29b3a7c43fc3@nixpkgs.nixlore.dev>
In-Reply-To: <576026@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026/commits/29b3a7c43fc30655bbc3169f94bc0cf8746bfb3c
X-GitHub-Login: TheLubab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksdb/default.nix | 4 ++++
 pkgs/by-name/ro/rocksdb/package.nix | 5 ++++-
 pkgs/top-level/all-packages.nix     | 1 +
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rocksdb/default.nix b/pkgs/by-name/ro/rocksdb/default.nix
index 98c814947936..305444dd3a63 100644
--- a/pkgs/by-name/ro/rocksdb/default.nix
+++ b/pkgs/by-name/ro/rocksdb/default.nix
@@ -1,4 +1,8 @@
 pkgs: {
+  rocksdb_11_8 = pkgs.callPackage ./package.nix {
+    version = "11.8.1";
+    hash = "sha256-zjOo0H8/qA879Lcw5wHp2BZzOhl+/wYluxKD9RCfQ+0=";
+  };
   rocksdb_9_10 = pkgs.callPackage ./package.nix {
     version = "9.10.0";
     hash = "sha256-G+DlQwEUyd7JOCjS1Hg1cKWmA/qAiK8UpUIKcP+riGQ=";
diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
index 47bd95b16c3f..e6633ef7505b 100644
--- a/pkgs/by-name/ro/rocksdb/package.nix
+++ b/pkgs/by-name/ro/rocksdb/package.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     inherit hash;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = lib.optional (
     lib.versionAtLeast finalAttrs.version "6.29.3" && enableLiburing
   ) ./fix-findliburing.patch;
@@ -75,9 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DWITH_GFLAGS=0"
     "-DUSE_RTTI=1"
     "-DROCKSDB_INSTALL_ON_WINDOWS=YES" # harmless elsewhere
-    (lib.optional sse42Support "-DFORCE_SSE42=1")
     "-DFAIL_ON_WARNINGS=NO"
   ]
+  ++ lib.optional sse42Support "-DFORCE_SSE42=1"
   ++ lib.optional (!enableShared) "-DROCKSDB_BUILD_SHARED=0";
 
   # otherwise "cc1: error: -Wformat-security ignored without -Wformat [-Werror=format-security]"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 999ec5bdb370..02db246b5f99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6270,6 +6270,7 @@ with pkgs;
   reposilitePlugins = recurseIntoAttrs (callPackage ../by-name/re/reposilite/plugins.nix { });
 
   inherit (import ../by-name/ro/rocksdb pkgs)
+    rocksdb_11_8
     rocksdb_9_10
     rocksdb_8_3
     ;
