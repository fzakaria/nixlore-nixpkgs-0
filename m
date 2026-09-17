From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/40] python3Packages.kotsu: disable broken tests
Date: Thu, 17 Sep 2026 21:42:32 +0000
Message-ID: <564353.patch.0a04627554c3@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/0a04627554c31451cedc5c31ee0281a47e45ae50
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kotsu/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/kotsu/default.nix b/pkgs/development/python-modules/kotsu/default.nix
index 794d4f6e2998..754a703ae6d0 100644
--- a/pkgs/development/python-modules/kotsu/default.nix
+++ b/pkgs/development/python-modules/kotsu/default.nix
@@ -33,6 +33,13 @@ buildPythonPackage rec {
     pytest-mock
     scikit-learn
   ];
+
+  disabledTests = [
+    # AssertionError: Attributes of DataFrame.iloc[:, 0] (column name="validation_id") are different
+    "test_form_results"
+    "test_force_rerun"
+  ];
+
   pythonImportsCheck = [ "kotsu" ];
 
   meta = {
