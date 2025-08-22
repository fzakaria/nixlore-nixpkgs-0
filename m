From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python313Packages.cymruwhois: disable failing test
Date: Fri, 22 Aug 2025 22:44:34 +0000
Message-ID: <436007.patch.9de8eb2c3d64@nixpkgs.nixlore.dev>
In-Reply-To: <436007@nixpkgs.nixlore.dev>
References: <436007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436007/commits/9de8eb2c3d64a002771ab4d17efd55b765febd23
X-GitHub-Login: LegusX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cymruwhois/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cymruwhois/default.nix b/pkgs/development/python-modules/cymruwhois/default.nix
index 070dc04cb0d4..5bca7d20f923 100644
--- a/pkgs/development/python-modules/cymruwhois/default.nix
+++ b/pkgs/development/python-modules/cymruwhois/default.nix
@@ -33,12 +33,15 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "cymruwhois" ];
 
   disabledTests = [
-    # Tests require network access
-    "test_asn"
     # AssertionError
     "test_doctest"
   ];
 
+  disabledTestPaths = [
+    # £Failed: 'yield' keyword is allowed in fixtures, but not in tests (test_common)
+    "tests/test_common_lookups.py"
+  ];
+
   meta = {
     description = "Python client for the whois.cymru.com service";
     homepage = "https://github.com/JustinAzoff/python-cymruwhois";
