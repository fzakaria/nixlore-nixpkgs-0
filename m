From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.inquirer: disable failing tests
Date: Sat, 21 Nov 2026 22:08:28 +0000
Message-ID: <591501.patch.4230ffe80faa@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/4230ffe80faa5003f89d6a880792ff4232ebc4fb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These happen due to a blessed update, but we can't keep blessed lagging
a year behind.
---
 .../python-modules/inquirer/default.nix       | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/development/python-modules/inquirer/default.nix b/pkgs/development/python-modules/inquirer/default.nix
index 51f2e816e51b..8ea6bdd12502 100644
--- a/pkgs/development/python-modules/inquirer/default.nix
+++ b/pkgs/development/python-modules/inquirer/default.nix
@@ -43,6 +43,37 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # Blessed 1.40+ XTGETTCAP terminal queries block in pexpect-based PTY tests.
+    # https://github.com/jquast/blessed/pull/375
+    "test_autocomplete"
+    "test_backspace"
+    "test_backspace_limit"
+    "test_change_selection"
+    "test_default_input"
+    "test_default_invert_selection_with_ctrl_i"
+    "test_default_selection"
+    "test_invalid_phone"
+    "test_locked_option_left_key"
+    "test_locked_option_space"
+    "test_locked_with_another_option"
+    "test_minimal_input"
+    "test_other_blank_input"
+    "test_other_input"
+    "test_other_select_choice"
+    "test_out_of_bounds_down"
+    "test_out_of_bounds_up"
+    "test_reset_with_ctrl_r"
+    "test_select_all_with_ctrl_a"
+    "test_select_last"
+    "test_select_one_more"
+    "test_select_the_third"
+    "test_select_with_arrows"
+    "test_shortcuts"
+    "test_unselect"
+    "test_unselect_with_arrows"
+  ];
+
   pythonImportsCheck = [ "inquirer" ];
 
   meta = {
