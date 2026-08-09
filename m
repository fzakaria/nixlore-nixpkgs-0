From: "Vincent Vanlaer" <vincenttc@volkihar.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gccNGPackages_15: enable quadmath
Date: Sun, 09 Aug 2026 21:02:57 +0000
Message-ID: <550901.patch.abd4a568e925@nixpkgs.nixlore.dev>
In-Reply-To: <550901@nixpkgs.nixlore.dev>
References: <550901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550901/commits/abd4a568e925f32923f81d6c09702410118545ca
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/ng/common/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/gcc/ng/common/default.nix b/pkgs/development/compilers/gcc/ng/common/default.nix
index 0e040fdb1320..fb6e4d7737b9 100644
--- a/pkgs/development/compilers/gcc/ng/common/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/default.nix
@@ -131,6 +131,7 @@ makeScopeWithSplicing' {
           "-B${targetGccPackages.libssp}/lib"
           "-B${targetGccPackages.libatomic}/lib"
           "-B${targetGccPackages.libgomp}/lib"
+          "-B${targetGccPackages.libquadmath}/lib/"
           "-B${targetGccPackages.libgfortran}/lib/"
         ];
       };
@@ -148,6 +149,7 @@ makeScopeWithSplicing' {
           "-B${targetGccPackages.libatomic}/lib"
           "-B${targetGccPackages.libgomp}/lib"
           "-I${targetGccPackages.libgomp}/lib/gcc/${metadata.release_version}/include"
+          "-B${targetGccPackages.libquadmath}/lib/"
         ];
       };
 
@@ -164,6 +166,8 @@ makeScopeWithSplicing' {
           "-B${targetGccPackages.libatomic}/lib"
           "-B${targetGccPackages.libgomp}/lib"
           "-I${targetGccPackages.libgomp}/lib/gcc/${metadata.release_version}/include"
+          "-B${targetGccPackages.libquadmath}/lib/"
+          "-I${targetGccPackages.libquadmath}/lib/gcc/${metadata.release_version}/include"
         ];
       };
 
