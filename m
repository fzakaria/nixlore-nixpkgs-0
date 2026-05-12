From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aocd: disable test_main_user_ambiguous on python 3.14
Date: Tue, 12 May 2026 07:06:41 +0000
Message-ID: <519287.patch.74f86d5bfdee@nixpkgs.nixlore.dev>
In-Reply-To: <519287@nixpkgs.nixlore.dev>
References: <519287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519287/commits/74f86d5bfdee5886ae9f8e58576363e9f8881d2c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aocd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/aocd/default.nix b/pkgs/development/python-modules/aocd/default.nix
index 888742aafac2..bb1b1a0c4281 100644
--- a/pkgs/development/python-modules/aocd/default.nix
+++ b/pkgs/development/python-modules/aocd/default.nix
@@ -14,6 +14,7 @@
   pytest-socket,
   pytestCheckHook,
   python-dateutil,
+  pythonAtLeast,
   requests,
   requests-mock,
   rich,
@@ -63,6 +64,11 @@ buildPythonPackage rec {
     "tests/"
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # argparse prog detection changed in 3.14
+    "test_main_user_ambiguous"
+  ];
+
   pythonImportsCheck = [ "aocd" ];
 
   meta = {
