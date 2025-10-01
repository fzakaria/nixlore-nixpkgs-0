From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amd-blis: cleanup, refactor
Date: Wed, 01 Oct 2025 11:30:08 +0000
Message-ID: <447706.patch.99dad401f1aa@nixpkgs.nixlore.dev>
In-Reply-To: <447706@nixpkgs.nixlore.dev>
References: <447706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447706/commits/99dad401f1aab813c5ea6e90b77b008b3a27f2e6
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* use finalAttrs
* remove `wiht lib;` from meta
* update comments
---
 pkgs/by-name/am/amd-blis/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/am/amd-blis/package.nix b/pkgs/by-name/am/amd-blis/package.nix
index 65106043809c..a6c7a2a2f4f7 100644
--- a/pkgs/by-name/am/amd-blis/package.nix
+++ b/pkgs/by-name/am/amd-blis/package.nix
@@ -10,7 +10,7 @@
 
   # Target architecture. "amdzen" compiles kernels for all Zen
   # generations. To build kernels for specific Zen generations,
-  # use "zen", "zen2", "zen3", or "zen4".
+  # use "zen", "zen2", "zen3", "zen4", or "zen5".
   withArchitecture ? "amdzen",
 
   # Enable OpenMP-based threading.
@@ -22,14 +22,14 @@ let
   blasIntSize = if blas64 then "64" else "32";
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "amd-blis";
   version = "5.1";
 
   src = fetchFromGitHub {
     owner = "amd";
     repo = "blis";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-hqb/Q1CBqtC4AXqHNd7voewGUD675hJ9IwvP3Mn9b+M=";
   };
 
@@ -66,11 +66,11 @@ stdenv.mkDerivation rec {
     ln -s $out/lib/libcblas.so.3 $out/lib/libcblas.so
   '';
 
-  meta = with lib; {
+  meta = {
     description = "BLAS-compatible library optimized for AMD CPUs";
     homepage = "https://developer.amd.com/amd-aocl/blas-library/";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.markuskowa ];
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.markuskowa ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
