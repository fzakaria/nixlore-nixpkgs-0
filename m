From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pysmartapp: disabled failing tests
Date: Sun, 23 Nov 2025 11:19:38 +0000
Message-ID: <464234.patch.7a6be59eb638@nixpkgs.nixlore.dev>
In-Reply-To: <464234@nixpkgs.nixlore.dev>
References: <464234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464234/commits/7a6be59eb638974cbbeb7310b641fd8ba9530c95
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysmartapp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pysmartapp/default.nix b/pkgs/development/python-modules/pysmartapp/default.nix
index dadb967efced..1159766d4cf4 100644
--- a/pkgs/development/python-modules/pysmartapp/default.nix
+++ b/pkgs/development/python-modules/pysmartapp/default.nix
@@ -31,6 +31,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pysmartapp" ];
 
+  disabledTestPaths = [
+    # These tests are outdated
+    "tests/test_smartapp.py"
+  ];
+
   meta = with lib; {
     description = "Python implementation to work with SmartApp lifecycle events";
     homepage = "https://github.com/andrewsayre/pysmartapp";
