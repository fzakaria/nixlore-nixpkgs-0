From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/40] python3Packages.vega: disable broken tests due to newer dependencies
Date: Thu, 17 Sep 2026 21:42:30 +0000
Message-ID: <564353.patch.d7018db1e4e0@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/d7018db1e4e0e5974a535265bc6d1b91eac569ed
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vega/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/vega/default.nix b/pkgs/development/python-modules/vega/default.nix
index c9b90e76c2d5..26db754f0965 100644
--- a/pkgs/development/python-modules/vega/default.nix
+++ b/pkgs/development/python-modules/vega/default.nix
@@ -49,6 +49,9 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # these tests are broken with jupyter-notebook >= 7
     "vega/tests/test_entrypoint.py"
+
+    # (from pandas) ValueError("Invalid frequency: H. Failed to parse with error message: KeyError('H'). Did you mean h?")
+    "vega/tests/test_utils.py::test_sanitize_dataframe"
   ];
 
   pythonImportsCheck = [ "vega" ];
