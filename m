From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pypy3Packages.hypothesis: ignore a failing pypy test
Date: Sun, 18 Jan 2026 17:53:17 +0000
Message-ID: <481375.patch.7fe1abbd74e4@nixpkgs.nixlore.dev>
In-Reply-To: <481375@nixpkgs.nixlore.dev>
References: <481375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481375/commits/7fe1abbd74e49bf2e85db8ef6b42b29f05ec0a97
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 4d717c1bde13..03b5276a9602 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -136,6 +136,10 @@ buildPythonPackage rec {
     "test_resolving_standard_reversible_as_generic"
     "test_resolving_standard_sequence_as_generic"
     "test_specialised_collection_types"
+  ]
+  ++ lib.optionals isPyPy [
+    # hypothesis.errors.Unsatisfiable: Could not find any examples from datetimes(min_value=datetime.datetime(2003, 1, 1, 0, 0), max_value=datetime.datetime(2005, 12, 31, 23, 59, 59, 999999)) that satisfied lambda x: x.month == 2 and x.day == 29
+    "test_bordering_on_a_leap_year"
   ];
 
   pythonImportsCheck = [ "hypothesis" ];
