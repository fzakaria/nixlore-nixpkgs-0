From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/99] cudaPackages.cuda_nvml_dev: don't symlink lib/stubs into lib
Date: Thu, 28 Aug 2025 00:24:24 +0000
Message-ID: <437723.patch.e3adc1f6feb3@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/e3adc1f6feb35f5cb85f4152dd3f8e3c0e8be16b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/cuda_nvml_dev.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvml_dev.nix b/pkgs/development/cuda-modules/packages/cuda_nvml_dev.nix
index 516ddf67fbcf..cb97f2c76210 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvml_dev.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvml_dev.nix
@@ -30,8 +30,6 @@ buildRedist (finalAttrs: {
       nixLog "creating versioned symlink for libnvidia-ml.a stub"
       ln -sr libnvidia-ml.a libnvidia-ml.a.1
     fi
-    nixLog "creating symlinks for stubs in lib directory"
-    ln -srt "''${!outputStubs:?}/lib/" *.so *.so.*
     popd >/dev/null
   '';
 
