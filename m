From: "Nick Lewis" <nick@floxdev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openfga-sdk: Fix tests on Python 3.12
Date: Mon, 01 Jun 2026 21:24:34 +0000
Message-ID: <526878.patch.0556177ed5a1@nixpkgs.nixlore.dev>
In-Reply-To: <526878@nixpkgs.nixlore.dev>
References: <526878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526878/commits/0556177ed5a1aabc13f640111714f66a1a0575b2
X-GitHub-Login: nicklewis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openfga-sdk/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/openfga-sdk/default.nix b/pkgs/development/python-modules/openfga-sdk/default.nix
index 5fe2308eb536..03470cbc19b5 100644
--- a/pkgs/development/python-modules/openfga-sdk/default.nix
+++ b/pkgs/development/python-modules/openfga-sdk/default.nix
@@ -41,15 +41,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     mock
+    pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-  ]
-  ++ lib.optionals (pythonAtLeast "3.13") [ pytest-asyncio ];
-
-  disabledTests = lib.optionals (pythonAtLeast "3.13") [
-    # These fail due to a race condition in the test mocks
-    "test_client_batch_check_multiple_request"
-    "test_client_batch_check_multiple_request_fail"
   ];
 
   meta = {
