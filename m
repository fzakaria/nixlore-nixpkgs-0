From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pagefind: Add missing build inputs
Date: Mon, 09 Nov 2026 16:16:26 +0000
Message-ID: <585555.patch.2f548a6f3afc@nixpkgs.nixlore.dev>
In-Reply-To: <585555@nixpkgs.nixlore.dev>
References: <585555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585555/commits/2f548a6f3afc2ce251bb748d7b5eb1fe562d82a2
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pagefind/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/pagefind/package.nix b/pkgs/by-name/pa/pagefind/package.nix
index 91bb3dc653c4..84f8cf876e6a 100644
--- a/pkgs/by-name/pa/pagefind/package.nix
+++ b/pkgs/by-name/pa/pagefind/package.nix
@@ -8,11 +8,13 @@
   gzip,
   nodejs,
   npmHooks,
+  pkg-config,
   python3,
   rustc,
   versionCheckHook,
   wasm-bindgen-cli_0_2_129,
   wasm-pack,
+  zstd,
   enableExtended ? true,
 }:
 
@@ -106,10 +108,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  buildInputs = [
+    zstd
+  ];
+
   nativeBuildInputs = [
     binaryen
     gzip
     nodejs
+    pkg-config
     rustc
     rustc.llvmPackages.lld
     wasm-bindgen-cli_0_2_129
