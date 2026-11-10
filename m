From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmer: fix build
Date: Tue, 10 Nov 2026 00:57:43 +0000
Message-ID: <585817.patch.6e72c18c9fe5@nixpkgs.nixlore.dev>
In-Reply-To: <585817@nixpkgs.nixlore.dev>
References: <585817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585817/commits/6e72c18c9fe5539bdce54359734bee064ae50970
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmer/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
index 2498f4917b45..820b738d4463 100644
--- a/pkgs/by-name/wa/wasmer/package.nix
+++ b/pkgs/by-name/wa/wasmer/package.nix
@@ -9,7 +9,10 @@
   nix-update,
   curl,
   writeShellApplication,
+  pkg-config,
   installShellFiles,
+  aws-lc,
+  zstd,
   llvmPackages_22,
   libffi,
   libxml2,
@@ -83,11 +86,16 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     rustPlatform.cargoSetupHook
     rustPlatform.bindgenHook
+    pkg-config
     installShellFiles
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
-  buildInputs = lib.optionals withLLVM [
+  buildInputs = [
+    aws-lc
+    zstd
+  ]
+  ++ lib.optionals withLLVM [
     llvmPackages_22.llvm
     libffi
     libxml2
