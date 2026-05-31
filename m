From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: move gtest from nativeCheckInputs to checkInputs
Date: Sun, 31 May 2026 00:40:30 +0000
Message-ID: <526174.patch.8bc4924d16fa@nixpkgs.nixlore.dev>
In-Reply-To: <526174@nixpkgs.nixlore.dev>
References: <526174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526174/commits/8bc4924d16fabd98758a9a0032c026654aa6f17b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 3a04c92bf309..a787ace51d44 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -364,6 +364,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   hardeningEnable = lib.optionals (effectiveStdenv.hostPlatform.system == "loongarch64-linux") [
     "nostrictaliasing"
   ];
+
   hardeningDisable = lib.optional effectiveStdenv.hostPlatform.isMusl "fortify";
 
   # perform parts of `tools/ci_build/github/linux/copy_strip_binary.sh`
@@ -381,6 +382,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   postFixup = lib.optionalString cudaSupport ''
     remove-references-to -t "${lib.getBin cuda_nvcc}" ''${!outputLib}/lib/libonnxruntime_providers_cuda.so
   '';
+
   disallowedRequisites = lib.optionals cudaSupport [ (lib.getBin cuda_nvcc) ];
 
   __structuredAttrs = true;
