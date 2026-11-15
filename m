From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llrCUDA: build for `cudaCapabilities` instead of `sm_61`
Date: Sun, 15 Nov 2026 20:40:49 +0000
Message-ID: <588739.patch.ec1d348cdd6f@nixpkgs.nixlore.dev>
In-Reply-To: <588739@nixpkgs.nixlore.dev>
References: <588739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588739/commits/ec1d348cdd6f79b8bdbe1a60f47c9612e1c7a888
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUDA 13 removed `sm_61`, which [the upstream Makefile hard-codes for the link step](https://github.com/primesearch/llrCUDA/blob/8131f37096d11abcdf1f124d42037562177b4249/Makefile#L6-L9).

Now we pass `cudaPackages.flags.gencodeString` to every `nvcc` call instead.

Assisted-By: Claude Opus 5.5

Ref: #587421
---
 pkgs/by-name/ll/llrCUDA/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/llrCUDA/package.nix b/pkgs/by-name/ll/llrCUDA/package.nix
index bcb3ad1f6cc5..1682362c68c0 100644
--- a/pkgs/by-name/ll/llrCUDA/package.nix
+++ b/pkgs/by-name/ll/llrCUDA/package.nix
@@ -27,7 +27,9 @@ backendStdenv.mkDerivation (finalAttrs: {
       --replace-fail "_chdir (buf)" "0/* _chdir (buf) */"
 
     substituteInPlace Makefile \
-      --replace-fail "/usr/local/cuda" "${cudaPackages.cuda_nvcc}"
+      --replace-fail "/usr/local/cuda" "${cudaPackages.cuda_nvcc}" \
+      --replace-fail "/bin/nvcc" "/bin/nvcc ${cudaPackages.flags.gencodeString}" \
+      --replace-fail "-arch sm_61" ""
   '';
 
   nativeBuildInputs = [
