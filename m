From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tetragon: 1.7.1 -> 1.8.0
Date: Thu, 05 Nov 2026 04:54:19 +0000
Message-ID: <583466.patch.ad39120116ba@nixpkgs.nixlore.dev>
In-Reply-To: <583466@nixpkgs.nixlore.dev>
References: <583466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583466/commits/ad39120116ba0ddd3ce0983aa0e47ab78bca986a
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetragon/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
index e053a7475b2d..d311f3c2f282 100644
--- a/pkgs/by-name/te/tetragon/package.nix
+++ b/pkgs/by-name/te/tetragon/package.nix
@@ -3,9 +3,9 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  go,
-  llvm,
-  clang_20,
+  go_1_27,
+  llvm_22,
+  clang_22,
   bash,
   writableTmpDirAsHomeHook,
   gitMinimal,
@@ -13,18 +13,19 @@
   nix-update-script,
 }:
 let
-  # https://github.com/cilium/tetragon/issues/5389
-  clang = clang_20;
+  go = go_1_27;
+  llvm = llvm_22;
+  clang = clang_22;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tetragon";
-  version = "1.7.1";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = "tetragon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ls+nEx5pGCpirhXve6taKW/5A1fiLGLMT7KjYPEiWHE=";
+    hash = "sha256-/UnmA3k3NcCEFA+JW19dbQCN9fUYAWkbKV+SGmRmdhw=";
   };
 
   nativeBuildInputs = [
