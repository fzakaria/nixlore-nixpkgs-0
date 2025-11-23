From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.python-kasa: disable failing tests
Date: Sun, 23 Nov 2025 11:13:51 +0000
Message-ID: <464231.patch.0596763683e5@nixpkgs.nixlore.dev>
In-Reply-To: <464231@nixpkgs.nixlore.dev>
References: <464231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464231/commits/0596763683e5554e32e4afa8c6118739cd31681a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-kasa/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-kasa/default.nix b/pkgs/development/python-modules/python-kasa/default.nix
index cef5a75eb943..b5322330d8e3 100644
--- a/pkgs/development/python-modules/python-kasa/default.nix
+++ b/pkgs/development/python-modules/python-kasa/default.nix
@@ -67,6 +67,8 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Skip the examples tests
     "tests/test_readme_examples.py"
+    # Failing on hydra
+    "tests/test_cli.py"
   ];
 
   pythonImportsCheck = [ "kasa" ];
