From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "btop: add normaliseNixPaths override"
Date: Sat, 17 Oct 2026 14:50:25 +0000
Message-ID: <575292.patch.975da1b63170@nixpkgs.nixlore.dev>
In-Reply-To: <575292@nixpkgs.nixlore.dev>
References: <575292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575292/commits/975da1b63170943ff184290b3e6bfd1c21d21b18
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btop/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/bt/btop/package.nix b/pkgs/by-name/bt/btop/package.nix
index ba4cc5dfd583..1d52d0885475 100644
--- a/pkgs/by-name/bt/btop/package.nix
+++ b/pkgs/by-name/bt/btop/package.nix
@@ -3,7 +3,6 @@
   config,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   removeReferencesTo,
   autoAddDriverRunpath,
@@ -13,7 +12,6 @@
   rocmPackages,
   cudaSupport ? config.cudaSupport,
   rocmSupport ? config.rocmSupport,
-  normaliseNixPaths ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,13 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3gECGBSWcGTYQkUlD4X2zrxZVvH2x2xfh5zdZ2jJbDQ=";
   };
 
-  patches = lib.optionals normaliseNixPaths [
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/NotAShelf/nyxexprs/refs/heads/main/pkgs/btop/patches/normalize_processes.patch";
-      hash = "sha256-mqnH5DmiJT5BNP3WzCjc1DjbIkGxt0u+PpPfmb9HAas=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
   ]
