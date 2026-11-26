From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: 1.0.0 -> 1.1.0
Date: Thu, 26 Nov 2026 14:41:10 +0000
Message-ID: <593663.patch.e67be87af33a@nixpkgs.nixlore.dev>
In-Reply-To: <593663@nixpkgs.nixlore.dev>
References: <593663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593663/commits/e67be87af33a6ecce4c0d4891058a0d52d9b5e85
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ggml-org/llama.cpp/releases/tag/v1.1.0
---
 pkgs/by-name/ll/llama-cpp/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 8bbaebdeaa4d..034ebeb3c888 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -79,6 +79,7 @@ let
 
   cudaBuildInputs = with cudaPackages; [
     cccl # <nv/target>
+    cuda_nvml_dev # nvml.h
 
     # A temporary hack for reducing the closure size, remove once cudaPackages
     # have stopped using lndir: https://github.com/NixOS/nixpkgs/issues/271792
@@ -102,7 +103,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "llama-cpp";
-  version = "1.0.0";
+  version = "1.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -116,7 +117,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aYziwYzK9Zj7sopAEsrANhMGs4BO0F2g0cDCGmYLxDA=";
+    hash = "sha256-0O3An2dgjy3HGF6T3ZDiEPwnv26+6B8os7htE6ocG8I=";
   };
 
   nativeBuildInputs = [
@@ -160,8 +161,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     "fortify3"
   ];
 
-  npmRoot = "tools/ui";
-  npmDepsHash = "sha256-0OJIueUN5oD/V2NtVcXTiRW59u2tJIG3OxW8aJ8JDBY=";
+  npmRoot = "ui/lib/ui";
+  npmDepsHash = "sha256-lKvSNPTG1Mh0Z+zC4yKhS/spZH+oz4BnznwhCqhrREE=";
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
@@ -174,6 +175,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     pushd ${finalAttrs.npmRoot}
+    substituteInPlace package.json --replace-fail " && publint" ""
     LLAMA_BUILD_NUMBER=${buildNumber} npm run build
     popd
   '';
@@ -262,6 +264,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # Tests convert_hf_to_gguf, which is not installed, and needs torch.
     "test-conversion-fp8"
     "test-kv-cache-scales"
+    # fails for sycl enabled builds because it needs access to compatible hardware
+    "test-mtmd-impl"
   ]
   # icpx DAZ/FTZ makes nlohmann treat 5e-324 as 0 and pass 0.0 to Python.
   ++ optionals syclSupport [
