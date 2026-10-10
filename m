From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.vllm: fix DeepJIT build
Date: Sat, 10 Oct 2026 18:38:22 +0000
Message-ID: <572573.patch.a2d78e019219@nixpkgs.nixlore.dev>
In-Reply-To: <572573@nixpkgs.nixlore.dev>
References: <572573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572573/commits/a2d78e0192191af3a00d6ba9696d37acd358df9c
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for `elfutils/libdwfl.h`.
---
 pkgs/development/python-modules/vllm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 566ee9e65a96..899c28f85fda 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -28,6 +28,7 @@
   setuptools-rust,
 
   # buildInputs
+  elfutils,
   oniguruma,
   onednn,
   zstd,
@@ -503,6 +504,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   ]
   ++ lib.optionals cudaSupport (
     mergedCudaLibraries
+    ++ [
+      elfutils
+    ]
     ++ (with cudaPackages; [
       nccl
       cudnn
