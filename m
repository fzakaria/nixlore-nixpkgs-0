From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cfn-lint: skip failing tests
Date: Sat, 04 Oct 2025 10:28:25 +0000
Message-ID: <448504.patch.cfff627c8bf4@nixpkgs.nixlore.dev>
In-Reply-To: <448504@nixpkgs.nixlore.dev>
References: <448504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448504/commits/cfff627c8bf44fc2a9b836cea637ec3aba775aab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 994329f595b848468e86c7ba449f76107e02b815)
---
 pkgs/development/python-modules/cfn-lint/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index 48846f063507..f86016212625 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -83,6 +83,13 @@ buildPythonPackage rec {
     export PATH=$out/bin:$PATH
   '';
 
+  disabledTestPaths = [
+    # tests fail starting on 2025-10-01
+    # related: https://github.com/aws-cloudformation/cfn-lint/issues/4125
+    "test/integration/test_quickstart_templates.py"
+    "test/integration/test_quickstart_templates_non_strict.py"
+  ];
+
   disabledTests = [
     # Requires git directory
     "test_update_docs"
