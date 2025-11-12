From: "jfietz@github" <jfietz@github>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucx: fix `./configure` error due to strict_deps and incorrect package
Date: Wed, 12 Nov 2025 02:16:16 +0000
Message-ID: <460835.patch.dd21a6dbf358@nixpkgs.nixlore.dev>
In-Reply-To: <460835@nixpkgs.nixlore.dev>
References: <460835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460835/commits/dd21a6dbf358c5286db83f9b19add2bda91e89f9
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was failing after strict_deps was enabled because a
line-change described in the todo at the top was not made. This commit
corrects this issue and follows the guidance from the todo.

Fixes: #459635
---
 pkgs/by-name/uc/ucx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
index 570ea4737645..ac43c32435bd 100644
--- a/pkgs/by-name/uc/ucx/package.nix
+++ b/pkgs/by-name/uc/ucx/package.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-dm"
     "--with-verbs=${lib.getDev rdma-core}"
   ]
-  ++ lib.optionals enableCuda [ "--with-cuda=${cudaPackages.cuda_cudart}" ]
+  ++ lib.optionals enableCuda [ "--with-cuda=${cudaPackages.cuda_nvcc}" ]
   ++ lib.optionals enableRocm [ "--with-rocm=${rocm}" ];
 
   postInstall = ''
