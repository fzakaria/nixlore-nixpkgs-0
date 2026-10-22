From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_cudart: fix libcuda stub path in cuda.pc for CUDA 13.4
Date: Thu, 22 Oct 2026 20:37:26 +0000
Message-ID: <577528.patch.f3c5c653019c@nixpkgs.nixlore.dev>
In-Reply-To: <577528@nixpkgs.nixlore.dev>
References: <577528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577528/commits/f3c5c653019c8bd1232670c08b45f54f82d89d66
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before CUDA 13.4, cuda-XX.Y.pc set libdir to lib and linked with
-L${libdir} -lcuda, though libcuda.so is only in lib/stubs; postPatch
fixed that by pointing libdir at lib/stubs. CUDA 13.4 changed Libs to
-L${libdir}/stubs, so with both changes the search path became
lib/stubs/stubs and anything linking libcuda through pkg-config failed
with "cannot find -lcuda".

Drop the extra /stubs. The install check now links a program through the
installed cuda and cudart package config files, so wrong library paths
fail the build.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../development/cuda-modules/packages/cuda_cudart.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
index 1b6a488c968c..2f82cf4344f9 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
@@ -10,6 +10,7 @@
   cuda_nvcc,
   cudaAtLeast,
   lib,
+  pkg-config,
 }:
 buildRedist (finalAttrs: {
   redistName = "cuda";
@@ -66,6 +67,8 @@ buildRedist (finalAttrs: {
     unset -v path
   ''
   # Patch the `cuda` package config files so they reference stubs
+  # NOTE: Before CUDA 13.4, libdir pointed at lib and Libs used -L${libdir}, though libcuda.so is only in lib/stubs.
+  # CUDA 13.4 changed Libs to -L${libdir}/stubs. Since libdir is set to the stubs directory here, drop the extra /stubs.
   # TODO: Will this always pull in the stubs output and cause its setup hook to be executed?
   + ''
     local path=""
@@ -74,6 +77,7 @@ buildRedist (finalAttrs: {
       sed -i \
         -e "s|^cudaroot\s*=.*\$||" \
         -e "s|^libdir\s*=.*/lib\$|libdir=''${!outputStubs:?}/lib/stubs|" \
+        -e "s|-L\''${libdir}/stubs\b|-L\''${libdir}|" \
         -e "s|^Libs\s*:\(.*\)\$|Libs: \1 -Wl,-rpath,${addDriverRunpath.driverLink}/lib|" \
         "$path"
     done < <(find -iname 'cuda-*.pc' -print0)
@@ -92,6 +96,13 @@ buildRedist (finalAttrs: {
     popd >/dev/null
   '';
 
+  # Link through the installed package config files, which fails if their library paths are wrong.
+  nativeInstallCheckInputs = [ pkg-config ];
+  postInstallCheck = ''
+    export PKG_CONFIG_PATH="$out/share/pkgconfig"
+    echo 'int main(void) { return 0; }' | $CC -x c - -o /dev/null $(pkg-config --libs cuda cudart)
+  '';
+
   # "Never again", cf. https://github.com/NixOS/nixpkgs/pull/457424
   disallowedRequisites = [ (lib.getBin cuda_nvcc) ];
 
