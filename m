From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xgrammar: skip failing test
Date: Thu, 26 Feb 2026 18:12:26 +0000
Message-ID: <494444.patch.8b37f1b3a9ce@nixpkgs.nixlore.dev>
In-Reply-To: <494444@nixpkgs.nixlore.dev>
References: <494444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494444/commits/8b37f1b3a9cee4f7261fbf91235e14f48c2a45d4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xgrammar/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index e62f29a55c8c..fb44ff711e69 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -94,6 +94,11 @@ buildPythonPackage rec {
     "test_json_schema_converter"
   ];
 
+  disabledTestPaths = [
+    # Requires internet access
+    "tests/python/test_structural_tag_converter.py"
+  ];
+
   pythonImportsCheck = [ "xgrammar" ];
 
   meta = {
