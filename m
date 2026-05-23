From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rnginline: disable test_file_url_roundtrip on python 3.14+
Date: Sat, 23 May 2026 13:59:41 +0000
Message-ID: <523373.patch.924237ac6626@nixpkgs.nixlore.dev>
In-Reply-To: <523373@nixpkgs.nixlore.dev>
References: <523373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523373/commits/924237ac6626796d2ec66281f3a83beeec7f9590
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rnginline/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/rnginline/default.nix b/pkgs/development/python-modules/rnginline/default.nix
index 2903291088b6..670e068e22b6 100644
--- a/pkgs/development/python-modules/rnginline/default.nix
+++ b/pkgs/development/python-modules/rnginline/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  pythonAtLeast,
   poetry-core,
   lxml,
   docopt-ng,
@@ -43,6 +44,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # pathname2url now emits RFC 1738 authority-prefixed file URLs for absolute paths
+    "test_file_url_roundtrip"
+  ];
+
   pythonImportsCheck = [ "rnginline" ];
 
   meta = {
