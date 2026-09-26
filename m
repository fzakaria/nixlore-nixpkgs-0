From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-memory-saver: fix compilation error with CUDA > 13
Date: Sat, 26 Sep 2026 16:27:39 +0000
Message-ID: <567203.patch.6de1efc2647a@nixpkgs.nixlore.dev>
In-Reply-To: <567203@nixpkgs.nixlore.dev>
References: <567203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567203/commits/6de1efc2647a167c1d5b95a7b189e2ade8d6693e
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch-memory-saver/default.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch-memory-saver/default.nix b/pkgs/development/python-modules/torch-memory-saver/default.nix
index cba5fd9c72c1..d5706fd0b1a5 100644
--- a/pkgs/development/python-modules/torch-memory-saver/default.nix
+++ b/pkgs/development/python-modules/torch-memory-saver/default.nix
@@ -53,7 +53,10 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     CUDA_HOME = symlinkJoin {
       name = "cudatoolkit-joined";
       paths = [
-        cudaPackages.cuda_nvcc # crt/host_defines.h
+        (
+          # crt/host_defines.h
+          if (cudaPackages.cudaAtLeast "13.0") then cudaPackages.cuda_crt else cudaPackages.cuda_nvcc
+        )
         cudaPackages.cuda_cudart # cuda_runtime_api.h
       ];
     };
