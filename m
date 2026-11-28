From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mfaktc: modernize
Date: Sat, 28 Nov 2026 21:16:08 +0000
Message-ID: <594724.patch.673251380430@nixpkgs.nixlore.dev>
In-Reply-To: <594724@nixpkgs.nixlore.dev>
References: <594724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594724/commits/6732513804305fea5de4de0a3485f20bebf5a52a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mf/mfaktc/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mf/mfaktc/package.nix b/pkgs/by-name/mf/mfaktc/package.nix
index 976a4af5073b..101e794bee7f 100644
--- a/pkgs/by-name/mf/mfaktc/package.nix
+++ b/pkgs/by-name/mf/mfaktc/package.nix
@@ -11,6 +11,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "mfaktc";
   version = "0.24.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "primesearch";
     repo = "mfaktc";
@@ -19,13 +22,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-t1YaNHFndgNJ5VnUXI8cDJ62bBL7M6Q+by2XKlUleyc=";
   };
 
-  enableParallelBuilding = true;
-  buildInputs = [
+  nativeBuildInputs = [
+    autoAddDriverRunpath
     cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
     cudaPackages.cuda_cudart
-    autoAddDriverRunpath
   ];
 
+  enableParallelBuilding = true;
+
   makeFlags = [
     "-C"
     "src"
@@ -55,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/primesearch/mfaktc";
     downloadPage = "https://github.com/primesearch/mfaktc/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/primesearch/mfaktc/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ dstremur ];
     license = lib.licenses.gpl3Plus;
     platforms = [ "x86_64-linux" ];
