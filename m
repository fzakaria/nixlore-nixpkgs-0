From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jaq: support WASI
Date: Sat, 24 Oct 2026 17:47:37 +0000
Message-ID: <578407.patch.01d86fe5be17@nixpkgs.nixlore.dev>
In-Reply-To: <578407@nixpkgs.nixlore.dev>
References: <578407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578407/commits/01d86fe5be17a8d64ec091996bec26e83161eeab
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On WASI, remove the `with-file-history` feature of `rustyline`, because `fd-lock` does not support WASI. Disable the default `mimalloc` feature. Build only the `jaq` crate, because `jaq-play` needs `wasm-bindgen`.

`pkgsCross.wasi32.jaq` gives `bin/jaq.wasm`, which runs in `wasmtime`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/ja/jaq/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ja/jaq/package.nix b/pkgs/by-name/ja/jaq/package.nix
index 584deb5710af..8ea2cd8d1b79 100644
--- a/pkgs/by-name/ja/jaq/package.nix
+++ b/pkgs/by-name/ja/jaq/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
@@ -22,6 +23,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-zU7LNHoUK1H+BoK5KvOF59lyfc1Vy2TxbaaCiQ6/H9E=";
 
+  # `fd-lock` (file history) and `mimalloc` do not support WASI.
+  # `jaq-play` needs `wasm-bindgen`.
+  ${if stdenv.hostPlatform.isWasi then "postPatch" else null} = ''
+    substituteInPlace jaq/Cargo.toml \
+      --replace-fail ', features = ["with-file-history"]' ""
+  '';
+  ${if stdenv.hostPlatform.isWasi then "buildNoDefaultFeatures" else null} = true;
+  ${if stdenv.hostPlatform.isWasi then "cargoBuildFlags" else null} = [
+    "-p"
+    "jaq"
+  ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
