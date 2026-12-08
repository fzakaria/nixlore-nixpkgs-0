From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.vllm: fix DeepJIT build
Date: Tue, 08 Dec 2026 12:11:33 +0000
Message-ID: <599214.patch.14fd5c5ff3e2@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214/commits/14fd5c5ff3e2fc6c763dd733efab4ccb27505a06
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/vllm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 81fdc3717f52..e92f64e3e7f5 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -28,6 +28,7 @@
   setuptools-rust,
 
   # buildInputs
+  elfutils,
   oniguruma,
   onednn,
   zstd,
@@ -527,6 +528,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   ]
   ++ lib.optionals cudaSupport (
     mergedCudaLibraries
+    ++ [
+      elfutils
+    ]
     ++ (with cudaPackages; [
       nccl
       cudnn
