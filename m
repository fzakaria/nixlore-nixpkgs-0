From: "aln730" <arnavgawas707@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torch: add gfx1010 and gfx1012 support
Date: Wed, 24 Jun 2026 17:43:42 +0000
Message-ID: <535026.patch.b7ede3686a74@nixpkgs.nixlore.dev>
In-Reply-To: <535026@nixpkgs.nixlore.dev>
References: <535026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535026/commits/b7ede3686a749f76136e0eeadad42f1eb6c141ff
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index f807e1a696e4..62da357a88af 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -179,13 +179,7 @@ let
     else if cudaSupport then
       gpuArchWarner supportedCudaCapabilities unsupportedCudaCapabilities
     else if rocmSupport then
-      lib.lists.subtractLists [
-        # Remove RDNA1 gfx101x archs from default ROCm support list to avoid
-        # use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
-        # TODO: Retest after ROCm 6.4 or torch 2.8
-        "gfx1010"
-        "gfx1012"
-      ] rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets
+      rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets
     else
       throw "No GPU targets specified"
   );
