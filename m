From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-vipaccess: fix build
Date: Sat, 04 Oct 2025 02:38:49 +0000
Message-ID: <448410.patch.804a13966f71@nixpkgs.nixlore.dev>
In-Reply-To: <448410@nixpkgs.nixlore.dev>
References: <448410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448410/commits/804a13966f715baf5216ebefe6a577fe9908d6cd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-vipaccess/default.nix              | 29 +++++++++++++------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-vipaccess/default.nix b/pkgs/development/python-modules/python-vipaccess/default.nix
index b0d9e090e0dd..b4c7e0d7bec1 100644
--- a/pkgs/development/python-modules/python-vipaccess/default.nix
+++ b/pkgs/development/python-modules/python-vipaccess/default.nix
@@ -5,7 +5,7 @@
   oath,
   pycryptodome,
   requests,
-  pytest,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -24,20 +24,31 @@ buildPythonPackage rec {
     requests
   ];
 
-  nativeCheckInputs = [ pytest ];
+  # unittest based tests using yield, imcompatible with pytest
   # test_check_token_detects_valid_hotp_token,
   # test_check_token_detects_valid_totp_token and
-  # test_check_token_detects_invlaid_token require network
-  checkPhase = ''
-    mv vipaccess vipaccess.hidden
-    pytest tests/ -k 'not test_check_token'
+  postPatch = ''
+    substituteInPlace tests/test_utils.py \
+      --replace-fail "test_check_TOTP_token_models" "check_TOTP_token_models" \
+      --replace-fail "test_check_HOTP_token_models" "check_HOTP_token_models"
   '';
 
-  meta = with lib; {
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    rm -rf vipaccess
+  '';
+
+  disabledTests = [
+    # cannot read vipaccess/version.py since we moved it away
+    "test_check_token_detects_invalid_token"
+  ];
+
+  meta = {
     description = "Free software implementation of Symantec's VIP Access application and protocol";
     mainProgram = "vipaccess";
     homepage = "https://github.com/dlenski/python-vipaccess";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aw ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aw ];
   };
 }
