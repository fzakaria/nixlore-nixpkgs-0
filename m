From: "Fred Clausen" <43556888+fredclausen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.frictionless: 5.18.1 -> 5.19.0
Date: Fri, 10 Jul 2026 17:48:04 +0000
Message-ID: <540458.patch.78abda50bc45@nixpkgs.nixlore.dev>
In-Reply-To: <540458@nixpkgs.nixlore.dev>
References: <540458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540458/commits/78abda50bc452e7bf760453db66a7fa81022205c
X-GitHub-Login: fredclausen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/frictionless/default.nix     | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/frictionless/default.nix b/pkgs/development/python-modules/frictionless/default.nix
index 68edce923de3..f8c414113f08 100644
--- a/pkgs/development/python-modules/frictionless/default.nix
+++ b/pkgs/development/python-modules/frictionless/default.nix
@@ -61,19 +61,19 @@
 
 buildPythonPackage rec {
   pname = "frictionless";
-  version = "5.18.1";
+  version = "5.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frictionlessdata";
     repo = "frictionless-py";
     tag = "v${version}";
-    hash = "sha256-svspEHcEw994pEjnuzWf0FFaYeFZuqriK96yFAB6/gI=";
+    hash = "sha256-/l+IXcyraXCwdrM7pWr1hvjiIasDzNUQt+mQAXHS+jM=";
   };
 
   postPatch = ''
     substituteInPlace frictionless/conftest.py \
-      --replace-fail "from pytest_cov.embed import cleanup_on_sigterm" "" \
+      --replace-fail "from pytest_cov.embed import cleanup_on_sigterm  # type: ignore" "pass" \
       --replace-fail "cleanup_on_sigterm()" ""
   '';
 
@@ -216,6 +216,17 @@ buildPythonPackage rec {
     "frictionless/indexer/__spec__/test_resource.py::test_resource_index_sqlite_on_progress[duckdb_url]"
   ];
 
+  disabledTests = [
+    # These encoding-detection tests use very short sample files with a single
+    # non-ascii byte, so chardet's confidence is low and its exact guess is
+    # sensitive to the precise chardet release under test. Upstream tuned
+    # these assertions against a newer chardet than the 6.0.0.post1 currently
+    # packaged in nixpkgs; see the discussion in
+    # https://github.com/frictionlessdata/frictionless-py/pull/1768
+    "test_resource_encoding_detection_accent"
+    "test_remote_loader_latin1"
+  ];
+
   pythonImportsCheck = [
     "frictionless"
   ];
