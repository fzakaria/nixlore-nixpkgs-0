From: "asleepyskye" <skye@vixen.lgbt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] rauthy: use system libs
Date: Thu, 29 Oct 2026 06:10:05 +0000
Message-ID: <580394.patch.ea8a8dbffc0e@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/ea8a8dbffc0e66a1b174c5d883fae90160929097
X-GitHub-Login: vcunat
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
 
