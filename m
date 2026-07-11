From: "aln730" <arnavgawas707@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surrealdb: 2.6.1 -> 3.0.0
Date: Sat, 11 Jul 2026 05:51:56 +0000
Message-ID: <540633.patch.10658b83fb94@nixpkgs.nixlore.dev>
In-Reply-To: <540633@nixpkgs.nixlore.dev>
References: <540633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540633/commits/10658b83fb947e50f513365c2384275da7dc4ee4
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 ++++++
 pkgs/by-name/su/surrealdb/package.nix | 12 +++++-------
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 09a2d77eebc9..16a0bd701891 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1463,6 +1463,12 @@
     githubId = 60479013;
     name = "Alma Cemerlic";
   };
+  aln730 = {
+    email = "arnsg730@proton.me";
+    github = "aln730";
+    githubId = 94751172;
+    name = "AGawas";
+  };
   Alper-Celik = {
     email = "alper@alper-celik.dev";
     name = "Alper Çelik";
diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index 2b72bd39f5d6..9d0662d48103 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -18,7 +18,7 @@ assert lib.assertMsg (builtins.elem backend [
 ]) "surrealdb: backend must be one of [ \"rocksdb\" \"surrealkv\" ]";
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = if hasRocksDB then "surrealdb" else "surrealdb-surrealkv";
-  version = "2.6.1";
+  version = "3.0.0";
 
   __structuredAttrs = true;
 
@@ -26,15 +26,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "surrealdb";
     repo = "surrealdb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dd6tabpSTh7IN9PLE4Zt/s1G7mNUwYfy+nEZpPTy8a8=";
+    hash = "sha256-KDVc5BTkJ5OwxANeXOBnerJihnKU6y72Dw8h1ARcj3U=";
   };
 
-  cargoHash = "sha256-lebSQPGnxW+3a7vWw3R7QYtHx04/DsRK/n8c/UT3FZo=";
+  cargoHash = "sha256-yemnwhcC5CsQgO29Qiau39QAVbGnrNsOG1dNen987HM=";
 
   # Upstream hard-codes `aarch64-linux-gnu-gcc` in `.cargo/config.toml`.
   # Remove it so Cargo uses nixpkgs' wrapped C toolchain instead.
   postPatch = ''
     rm .cargo/config.toml
+    sed -i '1i #![recursion_limit = "256"]' surrealdb/server/src/lib.rs
   '';
 
   buildNoDefaultFeatures = true;
@@ -44,10 +45,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "http"
     "scripting"
     "storage-mem"
-    "storage-surrealcs"
-    # Keep this enabled for the default RocksDB build to preserve upstream's
-    # default storage feature set. It can be dropped if `pkgs.surrealdb` is
-    # intentionally slimmed to RocksDB-only in a later change.
     "storage-surrealkv"
   ]
   ++ lib.optional hasRocksDB "storage-rocksdb";
@@ -94,6 +91,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "surreal";
     license = lib.licenses.bsl11;
     maintainers = with lib.maintainers; [
+      aln730
       sikmir
       happysalada
       siriobalmelli
