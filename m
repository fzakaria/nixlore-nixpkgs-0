From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 83/99] cudaPackages.autoAddCudaCompatRunpath: format with shfmt and lint with ShellCheck
Date: Thu, 28 Aug 2025 00:24:43 +0000
Message-ID: <437723.patch.4d389fba1f05@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/4d389fba1f05fed5c7f8d6fe52563617d53bbcd0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh
index d4b37cce05a7..000c911887a5 100644
--- a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh
+++ b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh
@@ -3,6 +3,7 @@
 # coming from the cuda_compat package by adding it to the RUNPATH.
 echo "Sourcing auto-add-cuda-compat-runpath-hook"
 
+# shellcheck disable=SC2157
 if [[ -z "@libcudaPath@" ]]; then
   echo "auto-add-cuda-compat-runpath-hook: cuda_compat not available, skipping hook"
   return
@@ -18,7 +19,7 @@ addCudaCompatRunpath() {
   elif [[ $# -gt 1 ]]; then
     nixLog "too many arguments" >&2
     exit 1
-  elif [[ "$1" == "" ]]; then
+  elif [[ $1 == "" ]]; then
     nixLog "empty library path" >&2
     exit 1
   else
