From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.huggingface-hub: add versionCheckHook
Date: Tue, 23 Sep 2025 22:24:46 +0000
Message-ID: <445655.patch.bf50dab494fd@nixpkgs.nixlore.dev>
In-Reply-To: <445655@nixpkgs.nixlore.dev>
References: <445655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445655/commits/bf50dab494fd5dca25dcdd08bed0a98754919bd3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/huggingface-hub/default.nix           | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index 0a2a992da1f2..8010b47c9a58 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -36,6 +36,9 @@
   graphviz,
   # tensorflow-testing
   keras,
+
+  # tests
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -100,8 +103,10 @@ buildPythonPackage rec {
     ];
   };
 
-  # Tests require network access.
-  doCheck = false;
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "version";
 
   pythonImportsCheck = [ "huggingface_hub" ];
 
