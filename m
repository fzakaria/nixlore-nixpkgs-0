From: "Connor Alecks" <git@econnah.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btop: add hidePaths override
Date: Sat, 17 Oct 2026 12:42:46 +0000
Message-ID: <575237.patch.f417e826505e@nixpkgs.nixlore.dev>
In-Reply-To: <575237@nixpkgs.nixlore.dev>
References: <575237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575237/commits/f417e826505ef765c1763601fd36b2e954e2ea33
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btop/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/bt/btop/package.nix b/pkgs/by-name/bt/btop/package.nix
index 1d52d0885475..ba4cc5dfd583 100644
--- a/pkgs/by-name/bt/btop/package.nix
+++ b/pkgs/by-name/bt/btop/package.nix
@@ -3,6 +3,7 @@
   config,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   removeReferencesTo,
   autoAddDriverRunpath,
@@ -12,6 +13,7 @@
   rocmPackages,
   cudaSupport ? config.cudaSupport,
   rocmSupport ? config.rocmSupport,
+  normaliseNixPaths ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,6 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3gECGBSWcGTYQkUlD4X2zrxZVvH2x2xfh5zdZ2jJbDQ=";
   };
 
+  patches = lib.optionals normaliseNixPaths [
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/NotAShelf/nyxexprs/refs/heads/main/pkgs/btop/patches/normalize_processes.patch";
+      hash = "sha256-mqnH5DmiJT5BNP3WzCjc1DjbIkGxt0u+PpPfmb9HAas=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
   ]
