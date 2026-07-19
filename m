From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdown: replace checkPhase
Date: Sun, 19 Jul 2026 00:04:29 +0000
Message-ID: <543359.patch.efba1a7e20db@nixpkgs.nixlore.dev>
In-Reply-To: <543359@nixpkgs.nixlore.dev>
References: <543359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543359/commits/efba1a7e20db2ed65b75ff6e94408613cc5e106c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gdown/default.nix            | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index 86894bb373b5..bbe91b01533e 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -10,6 +10,8 @@
   requests,
   setuptools,
   tqdm,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -37,9 +39,18 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ requests.optional-dependencies.socks;
 
-  checkPhase = ''
-    $out/bin/gdown --help > /dev/null
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTestPaths = [
+    # requires network
+    "tests/test___main__.py"
+    "tests/test_cached_download.py"
+    "tests/test_download.py"
+    "tests/test_download_folder.py"
+  ];
 
   pythonImportsCheck = [ "gdown" ];
 
