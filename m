From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/99] cudaPackages.markForCudatoolkitRootHook: format with shfmt and lint with ShellCheck
Date: Thu, 28 Aug 2025 00:24:44 +0000
Message-ID: <437723.patch.88ea56107fd3@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/88ea56107fd3f5e1e43c140b2a0f00f50e0c1485
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../mark-for-cudatoolkit-root-hook.sh         | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/markForCudatoolkitRootHook/mark-for-cudatoolkit-root-hook.sh b/pkgs/development/cuda-modules/packages/markForCudatoolkitRootHook/mark-for-cudatoolkit-root-hook.sh
index 0abd651005c6..2540116c017b 100644
--- a/pkgs/development/cuda-modules/packages/markForCudatoolkitRootHook/mark-for-cudatoolkit-root-hook.sh
+++ b/pkgs/development/cuda-modules/packages/markForCudatoolkitRootHook/mark-for-cudatoolkit-root-hook.sh
@@ -1,25 +1,25 @@
 # shellcheck shell=bash
 
-(( ${hostOffset:?} == -1 && ${targetOffset:?} == 0)) || return 0
+((${hostOffset:?} == -1 && ${targetOffset:?} == 0)) || return 0
 
 echo "Sourcing mark-for-cudatoolkit-root-hook" >&2
 
 markForCUDAToolkit_ROOT() {
-    mkdir -p "${prefix:?}/nix-support"
-    local markerPath="$prefix/nix-support/include-in-cudatoolkit-root"
+  mkdir -p "${prefix:?}/nix-support"
+  local markerPath="$prefix/nix-support/include-in-cudatoolkit-root"
 
-    # Return early if the file already exists.
-    [[ -f "$markerPath" ]] && return 0
+  # Return early if the file already exists.
+  [[ -f $markerPath ]] && return 0
 
-    # Always create the file, even if it's empty, since setup-cuda-hook relies on its existence.
-    # However, only populate it if strictDeps is not set.
-    touch "$markerPath"
+  # Always create the file, even if it's empty, since setup-cuda-hook relies on its existence.
+  # However, only populate it if strictDeps is not set.
+  touch "$markerPath"
 
-    # Return early if strictDeps is set.
-    [[ -n "${strictDeps-}" ]] && return 0
+  # Return early if strictDeps is set.
+  [[ -n ${strictDeps-} ]] && return 0
 
-    # Populate the file with the package name and output.
-    echo "${pname:?}-${output:?}" > "$markerPath"
+  # Populate the file with the package name and output.
+  echo "${pname:?}-${output:?}" >"$markerPath"
 }
 
 fixupOutputHooks+=(markForCUDAToolkit_ROOT)
