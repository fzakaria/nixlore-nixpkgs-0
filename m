From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tantivy-go: strip llvm sections to satisfy newer go linker
Date: Sat, 28 Nov 2026 11:44:15 +0000
Message-ID: <594545.patch.6488fda546a9@nixpkgs.nixlore.dev>
In-Reply-To: <594545@nixpkgs.nixlore.dev>
References: <594545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594545/commits/6488fda546a99bce00ac02aed9ee91c3e4bb9f75
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/golang/go/issues/82572
---
 pkgs/by-name/ta/tantivy-go/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index 0f98b279bac5..d3111db09393 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -4,6 +4,7 @@
   pkg-config,
   rustPlatform,
   zstd,
+  llvmPackages,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,7 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/rust";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    llvmPackages.llvm
+  ];
 
   buildInputs = [ zstd ];
 
@@ -37,6 +41,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     chmod +w ../bindings.h
   '';
 
+  # Removes LLVM sections rejected by go linker in dependent packages (anytype-heart)
+  # github.com/anyproto/anytype-heart/pkg/lib/localstore/ftsearch: disallowed LTO section ".llvmbc" in #cgo LDFLAGS: /build/source/deps/libs/linux-arm64-musl/libtantivy_go.a
+  postInstall = ''
+    llvm-objcopy --remove-section=.llvmbc --remove-section=.llvmcmd $out/lib/libtantivy_go.a
+  '';
+
   meta = {
     description = "Tantivy go bindings";
     homepage = "https://github.com/anyproto/tantivy-go";
