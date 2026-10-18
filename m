From: "Anders E.V. Lundstedt" <git@anderslundstedt.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trgui-ng: fix build on darwin
Date: Sun, 18 Oct 2026 19:26:25 +0000
Message-ID: <575722.patch.daadf9ea6078@nixpkgs.nixlore.dev>
In-Reply-To: <575722@nixpkgs.nixlore.dev>
References: <575722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575722/commits/daadf9ea6078c3b8ab8dc8e6e1505bc6eb48971e
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin the dependency chain rodio -> cpal -> coreaudio-rs ->
coreaudio-sys generates bindings with bindgen at build time, which
needs libclang. Nothing in the derivation sets LIBCLANG_PATH, so the
build fails:

  thread 'main' panicked at bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: "couldn't find any valid shared libraries
  matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment
  variable to a path where one of these files can be found
  (invalid: [])"

Add rustPlatform.bindgenHook on darwin, which sets LIBCLANG_PATH and
BINDGEN_EXTRA_CLANG_ARGS. The linux derivation is unchanged.

Assisted by: Claude Opus 5 (effort: extra)
---
 pkgs/by-name/tr/trgui-ng/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tr/trgui-ng/package.nix b/pkgs/by-name/tr/trgui-ng/package.nix
index 70580a5e1f04..b27d00a3614f 100644
--- a/pkgs/by-name/tr/trgui-ng/package.nix
+++ b/pkgs/by-name/tr/trgui-ng/package.nix
@@ -76,6 +76,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     cargo-tauri.hook
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # coreaudio-sys runs bindgen, which needs libclang
+    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
