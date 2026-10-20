From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] umpire: fix cuda build
Date: Tue, 20 Oct 2026 10:16:57 +0000
Message-ID: <576324.patch.e29b5cb8944a@nixpkgs.nixlore.dev>
In-Reply-To: <576324@nixpkgs.nixlore.dev>
References: <576324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576324/commits/e29b5cb8944a8580bdffddc64837f9d8a4569829
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umpire/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/um/umpire/package.nix b/pkgs/by-name/um/umpire/package.nix
index 4f12dd9f9fa9..ccf1cc71c2bb 100644
--- a/pkgs/by-name/um/umpire/package.nix
+++ b/pkgs/by-name/um/umpire/package.nix
@@ -61,6 +61,9 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals cudaSupport [
       "-DENABLE_CUDA=ON"
       (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
+      # The bundled camp test resource_aware_pool_tests.cpp uses brace-
+      # initialization syntax that nvcc cannot compile.
+      "-DENABLE_TESTS=OFF"
     ]
     ++ lib.optionals rocmSupport [
       "-DENABLE_HIP=ON"
