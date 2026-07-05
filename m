From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python3Package.pystiebeleltron: disable failing tests
Date: Sun, 05 Jul 2026 11:17:37 +0000
Message-ID: <538648.patch.8ec2af787e8e@nixpkgs.nixlore.dev>
In-Reply-To: <538648@nixpkgs.nixlore.dev>
References: <538648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538648/commits/8ec2af787e8e137320db110768ad33f629f14bb3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests have not been ported to a modern pymodbus version yet.
---
 pkgs/development/python-modules/pystiebeleltron/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pystiebeleltron/default.nix b/pkgs/development/python-modules/pystiebeleltron/default.nix
index 6583c95f29e9..1e9ba577a4fb 100644
--- a/pkgs/development/python-modules/pystiebeleltron/default.nix
+++ b/pkgs/development/python-modules/pystiebeleltron/default.nix
@@ -31,6 +31,11 @@ buildPythonPackage rec {
     pytest-mock
   ];
 
+  disabledTestPaths = [
+    # mock server is not compatible with pymodbus 3.13
+    "test/test_pystiebeleltron.py"
+  ];
+
   pythonImportsCheck = [ "pystiebeleltron" ];
 
   meta = {
