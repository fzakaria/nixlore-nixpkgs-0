From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.autofaiss: cleanup, fix build
Date: Mon, 03 Aug 2026 19:33:32 +0000
Message-ID: <548910.patch.3a1d0bd68789@nixpkgs.nixlore.dev>
In-Reply-To: <548910@nixpkgs.nixlore.dev>
References: <548910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548910/commits/3a1d0bd6878980155c6fecd56219bdc04c3848b4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autofaiss/default.nix       | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/autofaiss/default.nix b/pkgs/development/python-modules/autofaiss/default.nix
index ffe764851671..654fdb48380b 100644
--- a/pkgs/development/python-modules/autofaiss/default.nix
+++ b/pkgs/development/python-modules/autofaiss/default.nix
@@ -14,18 +14,20 @@
   numpy,
   pyarrow,
 
+  # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "autofaiss";
   version = "2.18.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "criteo";
     repo = "autofaiss";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-XuubpTxmyKdV9nWqLTljp5cNyIwLt2BKJYcBzwPNzD8=";
   };
 
@@ -40,12 +42,10 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
+    "pandas"
     # As of v2.15.4, autofaiss asks for fire<0.5 but we have fire v0.5.0 in
     # nixpkgs at the time of writing (2022-12-25).
     "fire"
-    # As of v2.15.3, autofaiss asks for pyarrow<8 but we have pyarrow v9.0.0 in
-    # nixpkgs at the time of writing (2022-12-15).
-    "pyarrow"
 
     # No official numpy2 support yet
     "numpy"
@@ -60,7 +60,9 @@ buildPythonPackage rec {
     pyarrow
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   disabledTests = [
     # Attempts to spin up a Spark cluster and talk to it which doesn't work in
@@ -81,8 +83,8 @@ buildPythonPackage rec {
     description = "Automatically create Faiss knn indices with the most optimal similarity search parameters";
     mainProgram = "autofaiss";
     homepage = "https://github.com/criteo/autofaiss";
-    changelog = "https://github.com/criteo/autofaiss/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/criteo/autofaiss/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ samuela ];
   };
-}
+})
