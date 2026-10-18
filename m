From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: do not check derivation
Date: Sun, 18 Oct 2026 19:17:32 +0000
Message-ID: <575716.patch.5ff7ce9da680@nixpkgs.nixlore.dev>
In-Reply-To: <575716@nixpkgs.nixlore.dev>
References: <575716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575716/commits/5ff7ce9da6806b8729d507ed328d03f14651c13e
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs the wasm32-wasip1 target, whose standard library is not
available.
---
 pkgs/by-name/wa/wasmtime/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 41d70d6a2ffa..6e8b87d9922b 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -77,16 +77,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ zstd ];
 
-  doCheck =
-    with stdenv.buildPlatform;
-    # SIMD tests are only executed on platforms that support all
-    # required processor features (e.g. SSE3, SSSE3 and SSE4.1 on x86_64):
-    # https://github.com/bytecodealliance/wasmtime/blob/v9.0.0/cranelift/codegen/src/isa/x64/mod.rs#L220
-    (isx86_64 -> sse3Support && ssse3Support && sse4_1Support)
-    &&
-      # The dependency `wasi-preview1-component-adapter` fails to build because of:
-      # error: linker `rust-lld` not found
-      !isAarch64;
+  # The test suite compiles guest programs for the wasm32-wasip1
+  # target, whose standard library is not shipped by the nixpkgs Rust
+  # toolchain, and also expects wasi-sdk.
+  doCheck = false;
 
   postInstall =
     let
