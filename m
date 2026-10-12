From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cudaPackages.nvpl_{blas,lapack}: add libgomp to runpath
Date: Mon, 12 Oct 2026 04:46:55 +0000
Message-ID: <573071.patch.517e797fae67@nixpkgs.nixlore.dev>
In-Reply-To: <573071@nixpkgs.nixlore.dev>
References: <573071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573071/commits/517e797fae67e7ddd1e9e1bd92b3932ced58b202
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OpenMP (gomp) interface layers dlopen libgomp.so.1 by bare soname,
which only resolves when the application has already loaded libgomp;
otherwise the process aborts with "cannot load libgomp.so.1".

Use the libgomp from stdenv rather than backendStdenv, matching the
libstdc++ buildRedist provides to autoPatchelfHook: NVPL is prebuilt,
so nvcc's compiler constraints don't apply, the rest of the process is
built with stdenv, and libgomp is backward compatible.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/development/cuda-modules/packages/nvpl_blas.nix  | 10 +++++++++-
 .../development/cuda-modules/packages/nvpl_lapack.nix | 11 ++++++++++-
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nvpl_blas.nix b/pkgs/development/cuda-modules/packages/nvpl_blas.nix
index be14c139b26d..bc9086655e19 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_blas.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_blas.nix
@@ -1,4 +1,8 @@
-{ buildRedist }:
+{
+  buildRedist,
+  lib,
+  stdenv,
+}:
 buildRedist {
   redistName = "nvpl";
   pname = "nvpl_blas";
@@ -10,6 +14,10 @@ buildRedist {
     "lib"
   ];
 
+  # The OpenMP interface layer dlopens libgomp.so.1 by bare soname. Use the libgomp from stdenv, like the libstdc++
+  # buildRedist provides: it's the one the rest of the process is built against, and libgomp is backward compatible.
+  appendRunpaths = [ "${lib.getLib stdenv.cc.cc}/lib" ];
+
   # The CMake config finds headers and libraries with find_path(... NO_DEFAULT_PATH) relative to the config file itself,
   # which lives in a different output; point the search prefix at the include and lib outputs instead.
   postFixup = ''
diff --git a/pkgs/development/cuda-modules/packages/nvpl_lapack.nix b/pkgs/development/cuda-modules/packages/nvpl_lapack.nix
index a1b59eb39fa6..499efd9035f6 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_lapack.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_lapack.nix
@@ -1,4 +1,9 @@
-{ buildRedist, nvpl_blas }:
+{
+  buildRedist,
+  lib,
+  nvpl_blas,
+  stdenv,
+}:
 buildRedist {
   redistName = "nvpl";
   pname = "nvpl_lapack";
@@ -12,6 +17,10 @@ buildRedist {
 
   buildInputs = [ nvpl_blas ];
 
+  # The OpenMP interface layer dlopens libgomp.so.1 by bare soname. Use the libgomp from stdenv, like the libstdc++
+  # buildRedist provides: it's the one the rest of the process is built against, and libgomp is backward compatible.
+  appendRunpaths = [ "${lib.getLib stdenv.cc.cc}/lib" ];
+
   # The CMake config finds headers and libraries with find_path(... NO_DEFAULT_PATH) relative to the config file itself,
   # which lives in a different output; point the search prefix at the include and lib outputs instead.
   postFixup = ''
