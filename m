From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.cfn-lint: skip failing tests
Date: Sat, 04 Oct 2025 14:59:07 +0000
Message-ID: <448555.patch.994329f595b8@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/994329f595b848468e86c7ba449f76107e02b815
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cfn-lint/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index e3bea6456b11..49345a232132 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -76,6 +76,13 @@ buildPythonPackage rec {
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
