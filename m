From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_22.libc: fix by using hdrgen unconditionally
Date: Mon, 11 May 2026 09:42:12 +0000
Message-ID: <518990.patch.be1817333d65@nixpkgs.nixlore.dev>
In-Reply-To: <518990@nixpkgs.nixlore.dev>
References: <518990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518990/commits/be1817333d654ee4e18a1b25b727d6b30d9772fc
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libc/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index 0ab8e8ae5d92..a51e07ce9bc2 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -31,6 +31,8 @@ let
       cp -r ${monorepoSrc}/third-party "$out"
     ''
   );
+
+  needHdrGen = isFullBuild || lib.versionAtLeast release_version "22";
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname version patches;
@@ -44,13 +46,13 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     ninja
   ]
-  ++ (lib.optional isFullBuild python3Packages.pyyaml);
+  ++ (lib.optional needHdrGen python3Packages.pyyaml);
 
   buildInputs = lib.optional (isFullBuild && stdenv.hostPlatform.isLinux) linuxHeaders;
 
   outputs = [ "out" ] ++ (lib.optional isFullBuild "dev");
 
-  postUnpack = lib.optionalString isFullBuild ''
+  postUnpack = lib.optionalString needHdrGen ''
     chmod +w $sourceRoot/../$pname/utils/hdrgen
     patchShebangs $sourceRoot/../$pname/utils/hdrgen/main.py
     chmod +x $sourceRoot/../$pname/utils/hdrgen/main.py
