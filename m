From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: fix darwin build
Date: Thu, 12 Nov 2026 18:03:21 +0000
Message-ID: <587290.patch.a0fadb49ee05@nixpkgs.nixlore.dev>
In-Reply-To: <587290@nixpkgs.nixlore.dev>
References: <587290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587290/commits/a0fadb49ee05e091a486f2e9647ccfe4fa8b58ec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 9c37cf9e9273..cf054210a34b 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -58,6 +58,7 @@
   rdma-core,
 
   # buildInputs
+  apple-sdk_26,
   openssl,
   numactl,
   llvmPackages,
@@ -684,6 +685,8 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   ++ lib.optionals rocmSupport [ rocmPackages.llvm.openmp ]
   ++ lib.optionals (cudaSupport || rocmSupport) [ effectiveMagma ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ numactl ]
+  # MPS code uses MTLLanguageVersion3_2/4_0, only declared in the macOS 26 SDK
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_26 ]
   ++ lib.optionals tritonSupport [ _tritonEffective ]
   ++ lib.optionals MPISupport [ mpi ]
   ++ lib.optionals rocmSupport [
