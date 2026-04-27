From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.joserfc: disable failing tests
Date: Mon, 27 Apr 2026 22:56:31 +0000
Message-ID: <514243.patch.f5be35adeb5d@nixpkgs.nixlore.dev>
In-Reply-To: <514243@nixpkgs.nixlore.dev>
References: <514243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514243/commits/f5be35adeb5d9a5c8939f184020670358bf171b0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test inputs don't match cryptography's expectations of what a private key
is supposed to look like.
---
 pkgs/development/python-modules/joserfc/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/joserfc/default.nix b/pkgs/development/python-modules/joserfc/default.nix
index 16fd842083c6..342a93b6bd00 100644
--- a/pkgs/development/python-modules/joserfc/default.nix
+++ b/pkgs/development/python-modules/joserfc/default.nix
@@ -36,6 +36,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ] ++ lib.concatAttrValues optional-dependencies;
 
+  disabledTests = [
+    # https://github.com/authlib/joserfc/issues/94
+    "test_ECDH_ES_with_EC_key"
+    "test_import_p512_key"
+    "test_ec_incorrect_curve"
+    "test_ES512"
+  ];
+
   pythonImportsCheck = [ "joserfc" ];
 
   meta = {
