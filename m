From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxscript: disable test requiring gpu
Date: Sun, 08 Mar 2026 22:22:57 +0000
Message-ID: <498052.patch.d99eb7be6fd7@nixpkgs.nixlore.dev>
In-Reply-To: <498052@nixpkgs.nixlore.dev>
References: <498052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498052/commits/d99eb7be6fd7c5f701ca1a254ea79aaff6217a6b
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxscript/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/onnxscript/default.nix b/pkgs/development/python-modules/onnxscript/default.nix
index 5107ede7157d..ae4db8294cf3 100644
--- a/pkgs/development/python-modules/onnxscript/default.nix
+++ b/pkgs/development/python-modules/onnxscript/default.nix
@@ -246,6 +246,8 @@ buildPythonPackage (finalAttrs: {
     "tests/ir/graph_view_test.py"
     "tests/ir/serde_roundtrip_test.py"
     "tests/optimizer/test_models.py"
+    # Wants GPU on ROCm
+    "tests/function_libs/torch_lib/ops_test.py"
   ];
 
   # Importing onnxruntime in the sandbox crashes on aarch64-linux:
