From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hashcat: cleanup ldpath, remove cudatoolkit
Date: Fri, 11 Sep 2026 22:08:46 +0000
Message-ID: <562407.patch.46f165a360e2@nixpkgs.nixlore.dev>
In-Reply-To: <562407@nixpkgs.nixlore.dev>
References: <562407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562407/commits/46f165a360e2ef292d1928e49db7548d36a4e528
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ha/hashcat/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
index e905d0bd94af..e09bf5df8a47 100644
--- a/pkgs/by-name/ha/hashcat/package.nix
+++ b/pkgs/by-name/ha/hashcat/package.nix
@@ -12,7 +12,7 @@
   ocl-icd,
   perl,
   python3,
-  rocmPackages ? { },
+  rocmPackages,
   rocmSupport ? config.rocmSupport,
   xxhash,
   zlib,
@@ -93,15 +93,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup =
     let
-      LD_LIBRARY_PATH = builtins.concatStringsSep ":" (
+      LD_LIBRARY_PATH = lib.makeLibraryPath (
         [
-          "${ocl-icd}/lib"
+          ocl-icd
         ]
         ++ lib.optionals cudaSupport [
-          "${cudaPackages.cudatoolkit}/lib"
+          cudaPackages.cuda_nvrtc
+          cudaPackages.cuda_cudart
         ]
         ++ lib.optionals rocmSupport [
-          "${rocmPackages.clr}/lib"
+          rocmPackages.clr
         ]
       );
     in
