From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.torch-geometric: merge lib.optionals w/ same condition
Date: Wed, 17 Dec 2025 00:45:47 +0000
Message-ID: <471507.patch.889c62968e2e@nixpkgs.nixlore.dev>
In-Reply-To: <471507@nixpkgs.nixlore.dev>
References: <471507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471507/commits/889c62968e2e67c2feb36e3d21ac97d4f9c7ebc7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/torch-geometric/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
index 18800e8304b9..2f8e90f876f6 100644
--- a/pkgs/development/python-modules/torch-geometric/default.nix
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -231,6 +231,9 @@ buildPythonPackage rec {
     "test_multiprocessing"
     "test_share_memory"
     "test_storage_tensor_methods"
+
+    # NotImplementedError: The operator 'aten::logspace.out' is not currently implemented for the MPS device.
+    "test_positional_encoding"
   ]
   ++ lib.optionals (pythonAtLeast "3.13") [
     # RuntimeError: Dynamo is not supported on Python 3.13+
@@ -246,10 +249,6 @@ buildPythonPackage rec {
 
     # RuntimeError: Boolean value of Tensor with more than one value is ambiguous
     "test_feature_store"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # NotImplementedError: The operator 'aten::logspace.out' is not currently implemented for the MPS device.
-    "test_positional_encoding"
   ];
 
   meta = {
