From: "J. T. Elscott" <78996170+99jte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashcat: add rocm support
Date: Wed, 20 Aug 2025 14:57:51 +0000
Message-ID: <435291.patch.b890e55c2eec@nixpkgs.nixlore.dev>
In-Reply-To: <435291@nixpkgs.nixlore.dev>
References: <435291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435291/commits/b890e55c2eecb88a6497cd392f911b20a6b37852
X-GitHub-Login: 99jte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just copy what's already done for CUDA.
---
 pkgs/by-name/ha/hashcat/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
index c4f8f9f6b295..20764257ffc4 100644
--- a/pkgs/by-name/ha/hashcat/package.nix
+++ b/pkgs/by-name/ha/hashcat/package.nix
@@ -12,6 +12,8 @@
   ocl-icd,
   perl,
   python3,
+  rocmPackages ? { },
+  rocmSupport ? config.rocmSupport,
   xxHash,
   zlib,
   libiconv,
@@ -43,7 +45,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     makeWrapper
   ]
-  ++ lib.optionals cudaSupport [
+  ++ lib.optionals (cudaSupport || rocmSupport) [
     addDriverRunpath
   ];
 
@@ -102,13 +104,16 @@ stdenv.mkDerivation rec {
         ++ lib.optionals cudaSupport [
           "${cudaPackages_12_4.cudatoolkit}/lib"
         ]
+        ++ lib.optionals rocmSupport [
+          "${rocmPackages.clr}/lib"
+        ]
       );
     in
     ''
       wrapProgram $out/bin/hashcat \
         --prefix LD_LIBRARY_PATH : ${lib.escapeShellArg LD_LIBRARY_PATH}
     ''
-    + lib.optionalString cudaSupport ''
+    + lib.optionalString (cudaSupport || rocmSupport) ''
       for program in $out/bin/hashcat $out/bin/.hashcat-wrapped; do
         isELF "$program" || continue
         addDriverRunpath "$program"
