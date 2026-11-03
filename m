From: "asleepyskye" <skye@vixen.lgbt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauthy: use system libs
Date: Tue, 03 Nov 2026 04:13:49 +0000
Message-ID: <582541.patch.ea8a8dbffc0e@nixpkgs.nixlore.dev>
In-Reply-To: <582541@nixpkgs.nixlore.dev>
References: <582541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582541/commits/ea8a8dbffc0e66a1b174c5d883fae90160929097
X-GitHub-Login: asleepyskye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rauthy/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 8eb334c4b9bd..3e2de81ab15f 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -7,12 +7,16 @@
   npmHooks,
   nodejs,
   nix-update-script,
-  perl,
+  pkg-config,
   wasm-pack,
   wasm-bindgen-cli_0_2_129,
+  aws-lc,
   binaryen,
   lld,
+  openssl,
   rust-jemalloc-sys-unprefixed,
+  sqlite,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rauthy";
@@ -30,12 +34,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     lld
     nodejs
     npmHooks.npmConfigHook
-    perl
+    pkg-config
     wasm-bindgen-cli_0_2_129
     wasm-pack
   ];
 
-  buildInputs = [ rust-jemalloc-sys-unprefixed ];
+  buildInputs = [
+    aws-lc
+    openssl
+    rust-jemalloc-sys-unprefixed
+    sqlite
+    zstd
+  ];
 
   npmRoot = "frontend";
 
