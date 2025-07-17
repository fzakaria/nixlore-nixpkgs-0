From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skops: Ignore new DeprecationWarning that breaks testing
Date: Thu, 17 Jul 2025 19:32:14 +0000
Message-ID: <426189.patch.ab1d06929d12@nixpkgs.nixlore.dev>
In-Reply-To: <426189@nixpkgs.nixlore.dev>
References: <426189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426189/commits/ab1d06929d12d9a5df2283fbbbbe24689f246657
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skops/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
index dc049fe200f3..6118c92dcb2a 100644
--- a/pkgs/development/python-modules/skops/default.nix
+++ b/pkgs/development/python-modules/skops/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "0.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "skops-dev";
     repo = "skops";
@@ -61,7 +59,11 @@ buildPythonPackage rec {
       # Segfaults on darwin
       "skops/io/tests/test_persist.py"
     ];
-
+  pytestFlags = [
+    # Warning from scipy.optimize in skops/io/tests/test_persist.py::test_dump_and_load_with_file_wrapper
+    # https://github.com/skops-dev/skops/issues/479
+    "-Wignore::DeprecationWarning"
+  ];
   pythonImportsCheck = [ "skops" ];
 
   meta = {
