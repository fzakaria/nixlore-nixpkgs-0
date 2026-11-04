From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vllm: add nvidia-cudnn-frontend and flashinfer-cubin to dependencies
Date: Wed, 04 Nov 2026 23:26:31 +0000
Message-ID: <583378.patch.a623966cf4ef@nixpkgs.nixlore.dev>
In-Reply-To: <583378@nixpkgs.nixlore.dev>
References: <583378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583378/commits/a623966cf4ef74d39487ce7a280d8c2fdc3acb61
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index bfdbb91234fb..b10b512105df 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -90,7 +90,9 @@
   py-libnuma,
   # cuda-only
   cupy,
+  flashinfer-cubin,
   flashinfer-python,
+  nvidia-cudnn-frontend,
   nvidia-ml-py,
   tokenspeed-mla,
   # cuda or rocm only
@@ -535,8 +537,6 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
 
   pythonRemoveDeps = [
     # Not packaged in nixpkgs.
-    "flashinfer-cubin"
-    "nvidia-cudnn-frontend"
     "apache-tvm-ffi" # vllm does not depend on it directly, its version is only pinned for compatibility with tilelang (also removed).
     "tilelang"
     "fastsafetensors"
@@ -621,7 +621,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   ]
   ++ lib.optionals cudaSupport [
     cupy
+    flashinfer-cubin
     flashinfer-python
+    nvidia-cudnn-frontend
     nvidia-ml-py
     tokenspeed-mla
   ]
