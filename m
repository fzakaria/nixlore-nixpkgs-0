From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages/cuda_compat: ignore `libcrypto` shared objects
Date: Thu, 24 Sep 2026 07:45:11 +0000
Message-ID: <566410.patch.0230cc1baac1@nixpkgs.nixlore.dev>
In-Reply-To: <566410@nixpkgs.nixlore.dev>
References: <566410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566410/commits/0230cc1baac1e9b3c2f729202c1875f318787125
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
index 09f04f143322..0155590713f9 100644
--- a/pkgs/development/cuda-modules/packages/cuda_compat.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_compat.nix
@@ -11,6 +11,9 @@ buildRedist {
     "libnvdla_runtime.so"
     "libnvrm_gpu.so"
     "libnvrm_mem.so"
+    # Not necessary for the core function
+    "libcrypto.so.1.1"
+    "libcrypto.so.3"
   ];
 
   meta = {
