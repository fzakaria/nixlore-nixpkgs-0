From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-continuwuity: make rocksdb overridable
Date: Wed, 15 Jul 2026 19:51:45 +0000
Message-ID: <542340.patch.8665aa3f1cd1@nixpkgs.nixlore.dev>
In-Reply-To: <542340@nixpkgs.nixlore.dev>
References: <542340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542340/commits/8665aa3f1cd122ea31cd870ec39e8926d0fc4f03
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/matrix-continuwuity/package.nix        | 30 ++++---------------
 .../ma/matrix-continuwuity/rocksdb.nix        | 26 ++++++++++++++++
 2 files changed, 31 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/ma/matrix-continuwuity/rocksdb.nix

diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index 9704ea3463bb..d869968dff47 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -6,7 +6,7 @@
   bzip2,
   zstd,
   stdenv,
-  rocksdb,
+  callPackage,
   nix-update-script,
   testers,
   matrix-continuwuity,
@@ -14,28 +14,7 @@
   liburing,
   nixosTests,
 }:
-let
-  rocksdb' =
-    (rocksdb.override {
-      # rocksdb does not support prefixed jemalloc, which is required on darwin
-      enableJemalloc = !stdenv.hostPlatform.isDarwin;
-      jemalloc = rust-jemalloc-sys-unprefixed;
-    }).overrideAttrs
-      (
-        final: old: {
-          version = "11.1.1";
-          src = fetchFromGitea {
-            domain = "forgejo.ellis.link";
-            owner = "continuwuation";
-            repo = "rocksdb";
-            rev = "3756b2b905e13216d8b56bcc783d814e7b073aff";
-            hash = "sha256-rSv4fr2bf9JJwdodgeuPCuceeh7k97KVxrAOC0wyPQY=";
-          };
 
-          patches = [ ];
-        }
-      );
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
   version = "26.7.1";
@@ -64,12 +43,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     ZSTD_SYS_USE_PKG_CONFIG = true;
-    ROCKSDB_INCLUDE_DIR = "${rocksdb'}/include";
-    ROCKSDB_LIB_DIR = "${rocksdb'}/lib";
+    ROCKSDB_INCLUDE_DIR = "${finalAttrs.rocksdb}/include";
+    ROCKSDB_LIB_DIR = "${finalAttrs.rocksdb}/lib";
   };
 
+  rocksdb = callPackage ./rocksdb.nix { }; # make used rocksdb version available (e.g., for backup scripts)
+
   passthru = {
-    rocksdb = rocksdb'; # make used rocksdb version available (e.g., for backup scripts)
     updateScript = nix-update-script { };
     tests = {
       version = testers.testVersion {
diff --git a/pkgs/by-name/ma/matrix-continuwuity/rocksdb.nix b/pkgs/by-name/ma/matrix-continuwuity/rocksdb.nix
new file mode 100644
index 000000000000..fcdeb4b77076
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-continuwuity/rocksdb.nix
@@ -0,0 +1,26 @@
+{
+  stdenv,
+  fetchFromGitea,
+  rocksdb,
+  rust-jemalloc-sys-unprefixed,
+}:
+
+(rocksdb.override {
+  # rocksdb does not support prefixed jemalloc, which is required on darwin
+  enableJemalloc = !stdenv.hostPlatform.isDarwin;
+  jemalloc = rust-jemalloc-sys-unprefixed;
+}).overrideAttrs
+  (
+    final: old: {
+      version = "11.1.1";
+      src = fetchFromGitea {
+        domain = "forgejo.ellis.link";
+        owner = "continuwuation";
+        repo = "rocksdb";
+        rev = "3756b2b905e13216d8b56bcc783d814e7b073aff";
+        hash = "sha256-rSv4fr2bf9JJwdodgeuPCuceeh7k97KVxrAOC0wyPQY=";
+      };
+
+      patches = [ ];
+    }
+  )
