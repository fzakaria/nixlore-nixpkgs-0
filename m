From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] typedb: libclang for librocksdb-sys bindgen via bindgenHook
Date: Sat, 19 Sep 2026 23:13:13 +0000
Message-ID: <565068.patch.2843b14b2a4f@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/2843b14b2a4fd124d5c90810cb2894f2bd49e2ba
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typedb/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/typedb/package.nix b/pkgs/by-name/ty/typedb/package.nix
index 5a358d840831..2408edba22e4 100644
--- a/pkgs/by-name/ty/typedb/package.nix
+++ b/pkgs/by-name/ty/typedb/package.nix
@@ -28,11 +28,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     # tonic-build (server/service/admin/proto) needs protoc at build time.
     protobuf
+    # librocksdb-sys runs bindgen at build time; the hook provides libclang.
+    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
-    # RocksDB (storage) C++ compression dependencies. The `bindgen-runtime`
-    # feature uses pre-generated bindings, so no libclang is required.
+    # RocksDB (storage) C++ compression dependencies.
     lz4
     zlib
     zstd
