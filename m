From: "Rishi Desai" <rishi@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 02:42:13 +0000
Message-ID: <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
In-Reply-To: <434890@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890/commits/a0c17836f0b41ab04f6ad82748aa596c08dfae5d
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rerun/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 952db5881c20..8bbebaa4fcd9 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -6,6 +6,7 @@
   # nativeBuildInputs
   binaryen,
   lld,
+  llvmPackages,
   pkg-config,
   protobuf,
   rustfmt,
@@ -31,7 +32,6 @@
     "map_view"
   ],
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
   version = "0.24.0";
@@ -99,6 +99,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nasm
   ];
 
+  # NOTE: Without setting these environment variables the web-viewer
+  # preBuild step uses the nix wrapped CC which doesn't support
+  # multiple targets including wasm32-unknown-unknown. These are taken
+  # from the following issue discussion in the rust ring crate:
+  # https://github.com/briansmith/ring/discussions/2581#discussioncomment-14096969
+  env =
+    let
+      inherit (llvmPackages) clang-unwrapped;
+      major-version = builtins.head (builtins.splitVersion clang-unwrapped.version);
+      # resource dir + builtins from the unwrapped clang
+      resourceDir = "${lib.getLib clang-unwrapped}/lib/clang/${major-version}";
+      includeDir = "${lib.getLib llvmPackages.libclang}/lib/clang/${major-version}/include";
+    in
+    {
+      CC_wasm32_unknown_unknown = lib.getExe clang-unwrapped;
+      CFLAGS_wasm32_unknown_unknown = "-isystem ${includeDir} -resource-dir ${resourceDir}";
+    };
+
   buildInputs = [
     freetype
     glib
