From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages.cuda_compat: ignore `libcrypto` shared objects
Date: Wed, 23 Sep 2026 19:02:29 +0000
Message-ID: <566290.patch.4692c021a8a6@nixpkgs.nixlore.dev>
In-Reply-To: <566290@nixpkgs.nixlore.dev>
References: <566290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566290/commits/4692c021a8a6602792d762f33a19a68923f6c74e
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They aren't really necessary for the functionality that we need
`cuda_compat` for.
---
 pkgs/development/cuda-modules/packages/cuda_compat.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_compat.nix b/pkgs/development/cuda-modules/packages/cuda_compat.nix
index bf17bdc25075..b46ea0e3fc0b 100644
--- a/pkgs/development/cuda-modules/packages/cuda_compat.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_compat.nix
@@ -30,6 +30,9 @@ else
       "libnvdla_runtime.so"
       "libnvrm_gpu.so"
       "libnvrm_mem.so"
+      # Not necessary for the core function
+      "libcrypto.so.1.1"
+      "libcrypto.so.3"
     ];
 
     meta = {
