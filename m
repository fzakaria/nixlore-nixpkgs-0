From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.libnvshmem: add "samples" and "test" outputs to reduce the closure size
Date: Tue, 13 Oct 2026 15:26:53 +0000
Message-ID: <573633.patch.f9cfe7a15666@nixpkgs.nixlore.dev>
In-Reply-To: <573633@nixpkgs.nixlore.dev>
References: <573633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573633/commits/f9cfe7a15666671824f6137e1c642c387b310f20
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ilan Joselevich <personal@ilanjoselevich.com>
---
 pkgs/development/cuda-modules/packages/libnvshmem.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index 13bdaef32634..a20f6836ac91 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -73,7 +73,13 @@ backendStdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Md2MGj0MB8O3o5KjDhYQzeeu6XH6R7JowaCQA6gF3rk=";
   };
 
-  outputs = [ "out" ];
+  # The examples and perftest binaries are most of the install, so they get outputs of their own.
+  # nvshmem-info stays in 'out' because NVSHMEMConfig.cmake imports it from 'out/bin'.
+  outputs = [
+    "out"
+    "samples"
+    "test"
+  ];
 
   nativeBuildInputs = [
     # libnvshmem_host dlopens libcuda.so.1 and libnvidia-ml.so.1 by bare soname
@@ -195,6 +201,9 @@ backendStdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     nixLog "moving top-level files in $out to $out/share"
     mv -v "$out"/{changelog,git_commit.txt,License.txt,version.txt} "$out/share/"
+
+    moveToOutput "bin/examples" "$samples"
+    moveToOutput "bin/perftest" "$tests"
   '';
 
   # These are all dlopen'd by bare soname, so buildInputs alone never reaches a RUNPATH. The contrast
