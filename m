From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surrealdb-surrealkv: init at 2.6.1
Date: Fri, 17 Apr 2026 07:15:33 +0000
Message-ID: <510806.patch.59f4a8c4ac6b@nixpkgs.nixlore.dev>
In-Reply-To: <510806@nixpkgs.nixlore.dev>
References: <510806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510806/commits/59f4a8c4ac6b295cbfd9b16a6a877924b70af57f
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../su/surrealdb-surrealkv/package.nix        |  7 ++++
 pkgs/by-name/su/surrealdb/package.nix         | 41 ++++++++++++++++---
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 44 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/su/surrealdb-surrealkv/package.nix

diff --git a/pkgs/by-name/su/surrealdb-surrealkv/package.nix b/pkgs/by-name/su/surrealdb-surrealkv/package.nix
new file mode 100644
index 000000000000..fcbd76ec604d
--- /dev/null
+++ b/pkgs/by-name/su/surrealdb-surrealkv/package.nix
@@ -0,0 +1,7 @@
+{
+  _surrealdbPackage,
+  callPackage,
+}:
+callPackage _surrealdbPackage {
+  backend = "surrealkv";
+}
diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index a489c71374fd..2b72bd39f5d6 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -7,11 +7,21 @@
   rocksdb,
   testers,
   protobuf,
+  backend ? "rocksdb",
 }:
+let
+  hasRocksDB = backend == "rocksdb";
+in
+assert lib.assertMsg (builtins.elem backend [
+  "rocksdb"
+  "surrealkv"
+]) "surrealdb: backend must be one of [ \"rocksdb\" \"surrealkv\" ]";
 rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "surrealdb";
+  pname = if hasRocksDB then "surrealdb" else "surrealdb-surrealkv";
   version = "2.6.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "surrealdb";
     repo = "surrealdb";
@@ -21,19 +31,34 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-lebSQPGnxW+3a7vWw3R7QYtHx04/DsRK/n8c/UT3FZo=";
 
-  # error: linker `aarch64-linux-gnu-gcc` not found
+  # Upstream hard-codes `aarch64-linux-gnu-gcc` in `.cargo/config.toml`.
+  # Remove it so Cargo uses nixpkgs' wrapped C toolchain instead.
   postPatch = ''
     rm .cargo/config.toml
   '';
 
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "allocator"
+    "allocation-tracking"
+    "http"
+    "scripting"
+    "storage-mem"
+    "storage-surrealcs"
+    # Keep this enabled for the default RocksDB build to preserve upstream's
+    # default storage feature set. It can be dropped if `pkgs.surrealdb` is
+    # intentionally slimmed to RocksDB-only in a later change.
+    "storage-surrealkv"
+  ]
+  ++ lib.optional hasRocksDB "storage-rocksdb";
+
   env = {
     PROTOC = "${protobuf}/bin/protoc";
     PROTOC_INCLUDE = "${protobuf}/include";
-
+  }
+  // lib.optionalAttrs hasRocksDB {
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
     ROCKSDB_LIB_DIR = "${rocksdb}/lib";
-
-    RUSTFLAGS = "--cfg surrealdb_unstable";
   };
 
   nativeBuildInputs = [
@@ -60,7 +85,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    description = "Scalable, distributed, collaborative, document-graph database, for the realtime web";
+    description =
+      if hasRocksDB then
+        "Scalable, distributed, collaborative, document-graph database, for the realtime web"
+      else
+        "SurrealDB with the SurrealKV storage backend";
     homepage = "https://surrealdb.com/";
     mainProgram = "surreal";
     license = lib.licenses.bsl11;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 787d1b82a9fc..ee6275451f06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7948,6 +7948,8 @@ with pkgs;
 
   home-assistant-cli = callPackage ../servers/home-assistant/cli.nix { };
 
+  _surrealdbPackage = ../by-name/su/surrealdb/package.nix;
+
   icingaweb2-ipl = callPackage ../servers/icingaweb2/ipl.nix { };
   icingaweb2-thirdparty = callPackage ../servers/icingaweb2/thirdparty.nix { };
   icingaweb2 = callPackage ../servers/icingaweb2 { };
