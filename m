From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qcodes: 0.54.4 -> 0.55.0
Date: Fri, 27 Feb 2026 14:00:09 +0000
Message-ID: <494827.patch.c006c45173d6@nixpkgs.nixlore.dev>
In-Reply-To: <494827@nixpkgs.nixlore.dev>
References: <494827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494827/commits/c006c45173d6aaafcb82c78aa345447d5380578e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qcodes/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
index d7610f8bdd5a..71ed450c421e 100644
--- a/pkgs/development/python-modules/qcodes/default.nix
+++ b/pkgs/development/python-modules/qcodes/default.nix
@@ -59,21 +59,24 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qcodes";
-  version = "0.54.4";
+  version = "0.55.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "Qcodes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xiD/Iy/5FVadOc9/AxUbGgpOlyli2g6/hwpY1J3/urE=";
+    hash = "sha256-Jk1QfC3jcU0x5lrgnEYdJ2w/HU84xdx3XpDPkXDzPtE=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail \
         'default-version = "0.54.0dev+Unknown"' \
-        'default-version = "${finalAttrs.version}"'
+        'default-version = "${finalAttrs.version}"' \
+      --replace-fail \
+        "'ignore:Model_336 is deprecated:qcodes.utils.deprecate.QCoDeSDeprecationWarning'," \
+        ""
   '';
 
   build-system = [
@@ -172,6 +175,8 @@ buildPythonPackage (finalAttrs: {
     "tests/dataset/measurement/test_load_legacy_data.py"
     # TypeError
     "tests/dataset/test_dataset_basic.py"
+    # qcodes.utils.deprecate.QCoDeSDeprecationWarning: Model_336 is deprecated
+    "tests/drivers/test_lakeshore_336_legacy.py"
   ];
 
   disabledTestMarks = [
