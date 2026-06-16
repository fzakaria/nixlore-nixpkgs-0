From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cfn-lint: disable tests that fail due to dependecy change
Date: Tue, 16 Jun 2026 14:40:04 +0000
Message-ID: <532345.patch.c4b226a5e732@nixpkgs.nixlore.dev>
In-Reply-To: <532345@nixpkgs.nixlore.dev>
References: <532345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532345/commits/c4b226a5e732cfabfc9fee3dd0384afecfe9d607
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cfn-lint/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index db06eac38155..cadc731a004a 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -67,6 +67,9 @@ buildPythonPackage rec {
   disabledTests = [
     # Requires git directory
     "test_update_docs"
+    # do not work with regex-2026.4.4
+    "test_templates"
+    "test_module_integration"
   ];
 
   pythonImportsCheck = [ "cfnlint" ];
