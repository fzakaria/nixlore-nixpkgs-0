From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: always create the spirv2dxil output
Date: Sun, 01 Nov 2026 13:56:03 +0000
Message-ID: <581769.patch.af6e924be4dc@nixpkgs.nixlore.dev>
In-Reply-To: <581769@nixpkgs.nixlore.dev>
References: <581769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581769/commits/af6e924be4dc759396e36ba7384d5474d4f8fc78
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mesa: create spirv2dxil output directory before moving files
---
 pkgs/development/libraries/mesa/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index f771869d3efc..f2381d896cd1 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -355,6 +355,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $opencl/etc/OpenCL/vendors/
     echo $opencl/lib/libRusticlOpenCL.so > $opencl/etc/OpenCL/vendors/rusticl.icd
 
+    mkdir -p $spirv2dxil
     moveToOutput bin/spirv2dxil $spirv2dxil
     moveToOutput "lib/libspirv_to_dxil*" $spirv2dxil
   '';
