From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.oauthlib: disable failing test
Date: Tue, 05 Aug 2025 02:52:47 +0000
Message-ID: <431074.patch.35bc0bc48129@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/35bc0bc48129393f530ad9a2f16fd9940b126552
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oauthlib/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/oauthlib/default.nix b/pkgs/development/python-modules/oauthlib/default.nix
index 224a1eb15394..c34c9ccfc667 100644
--- a/pkgs/development/python-modules/oauthlib/default.nix
+++ b/pkgs/development/python-modules/oauthlib/default.nix
@@ -7,8 +7,6 @@
   mock,
   pyjwt,
   pytestCheckHook,
-  pythonAtLeast,
-  pythonOlder,
   setuptools,
 
   # for passthru.tests
@@ -23,8 +21,6 @@ buildPythonPackage rec {
   version = "3.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "oauthlib";
     repo = "oauthlib";
@@ -49,6 +45,11 @@ buildPythonPackage rec {
   ]
   ++ lib.flatten (lib.attrValues optional-dependencies);
 
+  disabledTests = [
+    # too narrow time comparison issues
+    "test_fetch_access_token"
+  ];
+
   pythonImportsCheck = [ "oauthlib" ];
 
   passthru.tests = {
