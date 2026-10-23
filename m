From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum: fix build without Qt
Date: Fri, 23 Oct 2026 16:08:41 +0000
Message-ID: <577931.patch.058c4102b5c2@nixpkgs.nixlore.dev>
In-Reply-To: <577931@nixpkgs.nixlore.dev>
References: <577931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577931/commits/058c4102b5c2e6f921c3203fb553fcdad33f3078
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 784ef9e8be4c..176f5b4614b1 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -52,7 +52,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       cryptography
       dnspython
       jsonrpclib-pelix
-      matplotlib
       pbkdf2
       protobuf
       pysocks
@@ -76,6 +75,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       bitbox02
     ]
     ++ lib.optionals enableQt [
+      matplotlib
       pyqt6
       qdarkstyle
     ];
@@ -93,7 +93,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     python3.pkgs.pyqt6
   ];
   disabledTestPaths = lib.optionals (!enableQt) [
-    "tests/test_qml_types.py"
+    "tests/qml"
   ];
 
   postPatch =
