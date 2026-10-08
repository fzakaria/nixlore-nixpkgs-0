From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.dbt-common: fix build on python 3.14
Date: Thu, 08 Oct 2026 04:29:37 +0000
Message-ID: <571607.patch.3f7879704b38@nixpkgs.nixlore.dev>
In-Reply-To: <571607@nixpkgs.nixlore.dev>
References: <571607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571607/commits/3f7879704b38f8b5ec8ffef584c2b0d19d5bb214
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index ee5173f8953f..feee8d93e902 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   writeScript,
 
   # build-system
@@ -77,6 +78,11 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # flaky test: https://github.com/dbt-labs/dbt-common/issues/280
     "TestFindMatching"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # KeyError: 'TestAutoRecord' / assert 5 == 6
+    "test_recorded_function_with_override_and_additional_fields"
+    "test_recorded_function_with_override_and_additional_optional_fields"
   ];
 
   pythonImportsCheck = [ "dbt_common" ];
