From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.torch-bin: make compatibler to replace from source built torch
Date: Sat, 26 Sep 2026 10:51:09 +0000
Message-ID: <567144.patch.6742c389ff98@nixpkgs.nixlore.dev>
In-Reply-To: <567144@nixpkgs.nixlore.dev>
References: <567144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567144/commits/6742c389ff98a745ea2989ae8cb0faeafeecd114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/bin/default.nix       | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
index 6094e0f2343d..2cf391ce2f24 100644
--- a/pkgs/development/python-modules/torch/bin/default.nix
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -49,6 +49,14 @@ buildPythonPackage {
 
   format = "wheel";
 
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "cxxdev"
+  ];
+  cudaPropagateToOutput = "cxxdev";
+
   # determine supported interpreters by the ones we have x86_64-linux wheels for
   disabled = isPyPy || !(srcs ? "x86_64-linux-${pyVerNoDot}");
 
@@ -125,6 +133,8 @@ buildPythonPackage {
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     addAutoPatchelfSearchPath "$out/${python.sitePackages}/torch/lib"
+
+    mkdir -p "$cxxdev"
   '';
 
   # See https://github.com/NixOS/nixpkgs/issues/296179
@@ -155,6 +165,14 @@ buildPythonPackage {
     inherit (config) rocmSupport cudaSupport;
   };
 
+  # Expose mostly the same attrs as the source build to stay compatible
+  passthru = {
+    inherit cudaPackages;
+    cudaSupport = stdenv.hostPlatform.isLinux;
+    rocmSupport = false;
+    cudaCapabilities = lib.optionals stdenv.hostPlatform.isLinux cudaPackages.flags.cudaCapabilities;
+  };
+
   meta = {
     description = "PyTorch: Tensors and Dynamic neural networks in Python with strong GPU acceleration";
     homepage = "https://pytorch.org/";
