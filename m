From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_compat: fix meta.problems condition
Date: Mon, 28 Sep 2026 09:20:55 +0000
Message-ID: <567798.patch.852e4543e583@nixpkgs.nixlore.dev>
In-Reply-To: <567798@nixpkgs.nixlore.dev>
References: <567798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567798/commits/852e4543e58344ff456394d25e7ce79fb124789f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/cuda_compat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_compat.nix b/pkgs/development/cuda-modules/packages/cuda_compat.nix
index 08ba2218f84a..76239b729cb2 100644
--- a/pkgs/development/cuda-modules/packages/cuda_compat.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_compat.nix
@@ -20,7 +20,7 @@ buildRedist {
   meta = {
     description = "Provides minor version forward compatibility for the CUDA runtime";
     homepage = "https://docs.nvidia.com/deploy/cuda-compatibility";
-    problems = lib.optionalAttrs config.enableCudaDriverCompat {
+    problems = lib.optionalAttrs (!config.enableCudaDriverCompat) {
       cuda-compat-disabled = {
         kind = "broken";
         message = "cuda_compat must be explicitly enabled using config.enableCudaDriverCompat.";
