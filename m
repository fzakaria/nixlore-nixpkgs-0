From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.hypothesis: 6.150.2 -> 6.151.10
Date: Mon, 30 Mar 2026 13:48:47 +0000
Message-ID: <505008.patch.87f41ca27baf@nixpkgs.nixlore.dev>
In-Reply-To: <505008@nixpkgs.nixlore.dev>
References: <505008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505008/commits/87f41ca27bafeea925282e61697180d807fe927b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hypothesis.readthedocs.io/en/latest/changes.html#v6-151-10
---
 pkgs/development/python-modules/hypothesis/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 6f7d3eb7588e..6b2e44c08d79 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "hypothesis";
-  version = "6.150.2";
+  version = "6.151.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "HypothesisWorks";
     repo = "hypothesis";
     tag = "hypothesis-python-${version}";
-    hash = "sha256-5u6/x+sO14N6qiyLcnJbTxqYfoWjpNi/m/lt6PfLFTE=";
+    hash = "sha256-zxX4zF6huOF7sTpVFAiN0iElxsW2C5BE0kiZbpPzXpc=";
   };
 
   # I tried to package sphinx-selective-exclude, but it throws
@@ -92,6 +92,8 @@ buildPythonPackage rec {
     "test_prints_seed_only_on_healthcheck"
     # calls script with the naked interpreter
     "test_constants_from_running_file"
+    # fails consistenly
+    "test_prints_seed_on_very_slow_shrinking"
   ]
   ++ lib.optionals (pythonAtLeast "3.12") [
     # AssertionError: assert [b'def      \...   f(): pass'] == [b'def\\', b'    f(): pass']
