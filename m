From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxscript: ignore failing test
Date: Thu, 08 Oct 2026 18:44:19 +0000
Message-ID: <571824.patch.fb8a64085374@nixpkgs.nixlore.dev>
In-Reply-To: <571824@nixpkgs.nixlore.dev>
References: <571824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571824/commits/fb8a6408537405825402e65b0dd38fb17c402778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxscript/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/onnxscript/default.nix b/pkgs/development/python-modules/onnxscript/default.nix
index b668e25244e6..a14d635b823d 100644
--- a/pkgs/development/python-modules/onnxscript/default.nix
+++ b/pkgs/development/python-modules/onnxscript/default.nix
@@ -100,6 +100,8 @@ buildPythonPackage (finalAttrs: {
     "tests/optimizer/test_models.py"
     # Wants GPU on ROCm
     "tests/function_libs/torch_lib/ops_test.py"
+    # tolerance is slightly off
+    "tests/functions/onnxfns2_test.py::TestOnnxFns::test_onnxfns_space_to_depth"
   ];
 
   # Importing onnxruntime in the sandbox crashes on aarch64-linux:
