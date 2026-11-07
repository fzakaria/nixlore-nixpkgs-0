From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rdc: fix build
Date: Sat, 07 Nov 2026 22:06:32 +0000
Message-ID: <584714.patch.1de4c7d00c1a@nixpkgs.nixlore.dev>
In-Reply-To: <584714@nixpkgs.nixlore.dev>
References: <584714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584714/commits/1de4c7d00c1a710667338327322f43af681ee5b4
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixup after e40edc8e1fb59b572d9393799f8dd57712f9c948
---
 pkgs/development/rocm-modules/rdc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/rdc/default.nix b/pkgs/development/rocm-modules/rdc/default.nix
index 8c5debc4dec4..6825df228c58 100644
--- a/pkgs/development/rocm-modules/rdc/default.nix
+++ b/pkgs/development/rocm-modules/rdc/default.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_ROCRTEST=ON"
     "-DRSMI_INC_DIR=${rocm-smi}/include"
     "-DRSMI_LIB_DIR=${rocm-smi}/lib"
-    "-DGRPC_ROOT=${grpc}"
+    "-DGRPC_ROOT=${lib.getDev grpc}"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     "-DCMAKE_INSTALL_BINDIR=bin"
