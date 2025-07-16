From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashcat: use CUDA 12.4
Date: Wed, 16 Jul 2025 22:02:50 +0000
Message-ID: <425935.patch.ce1a2b068a73@nixpkgs.nixlore.dev>
In-Reply-To: <425935@nixpkgs.nixlore.dev>
References: <425935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425935/commits/ce1a2b068a73ecf4b9ad18ebd1c4a2a1c94bee93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to fix the following error:

ptxas application ptx input, line 9; fatal   : Unsupported .version 8.7; current version is '8.4'

(cherry picked from commit 432b7b8b6b2f5f54d3a94f9cda8b98d4f62a42c3)
---
 pkgs/by-name/ha/hashcat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
index 994c6daa561a..442b46b4d974 100644
--- a/pkgs/by-name/ha/hashcat/package.nix
+++ b/pkgs/by-name/ha/hashcat/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   addDriverRunpath,
   config,
-  cudaPackages ? { },
+  cudaPackages_12_4 ? { },
   cudaSupport ? config.cudaSupport,
   fetchurl,
   makeWrapper,
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
           "${ocl-icd}/lib"
         ]
         ++ lib.optionals cudaSupport [
-          "${cudaPackages.cudatoolkit}/lib"
+          "${cudaPackages_12_4.cudatoolkit}/lib"
         ]
       );
     in
