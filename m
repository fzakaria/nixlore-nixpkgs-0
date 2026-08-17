From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compliance-trestle: 3.12.0 -> 5.0.0
Date: Mon, 17 Aug 2026 12:56:17 +0000
Message-ID: <553648.patch.43238b4da85a@nixpkgs.nixlore.dev>
In-Reply-To: <553648@nixpkgs.nixlore.dev>
References: <553648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553648/commits/43238b4da85a8cd3af25b635bee55007215f0af9
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compliance-trestle/default.nix            | 35 +++++--------------
 1 file changed, 9 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/compliance-trestle/default.nix b/pkgs/development/python-modules/compliance-trestle/default.nix
index 6dd8bd6f61fd..481721353565 100644
--- a/pkgs/development/python-modules/compliance-trestle/default.nix
+++ b/pkgs/development/python-modules/compliance-trestle/default.nix
@@ -24,57 +24,36 @@
   python-frontmatter,
   requests,
   ruamel-yaml,
+  rfc8785,
+  securesystemslib,
 
   # tests
   datamodel-code-generator,
   pytestCheckHook,
   mypy,
 }:
-
-let
-  # nist-content is a git submodule, but using fetchSubmodules in src fails while recursing into
-  # nist-content itself.
-  # Thus we simply inject it after the fact in postPatch.
-  nist-content = fetchFromGitHub {
-    name = "nist-content";
-    owner = "usnistgov";
-    repo = "oscal-content";
-    rev = "941c978d14c57379fbf6f7fb388f675067d5bff7";
-    hash = "sha256-sDvNMheZZhk09YEfY5ocmZmAC3t3KenqD3PaNsi0mMU=";
-  };
-in
 buildPythonPackage (finalAttrs: {
   pname = "compliance-trestle";
-  version = "3.12.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oscal-compass";
     repo = "compliance-trestle";
     tag = "v${finalAttrs.version}";
-    # TODO: Try to fall back to fetchSubmodules at the next release
-    # fetchSubmodules = true;
-    hash = "sha256-4z+hJoykIwDRshtSyE94POy39cRNVqtT4L6KftNWG6w=";
+    fetchSubmodules = true;
+    hash = "sha256-8ObzK0P1syPw7L6m0LfCs507jruazxRNNwob5CzS6Zw=";
   };
 
   postPatch = ''
     substituteInPlace tests/trestle/misc/mypy_test.py \
       --replace-fail "trestle'," "${placeholder "out"}/bin/trestle',"
-  ''
-  # Replace the expected nist-content git submodule with the pre-fetched path.
-  + ''
-    rmdir ./nist-content
-    ln -s ${nist-content} ./nist-content
   '';
 
   build-system = [
     hatchling
   ];
 
-  pythonRelaxDeps = [
-    "cryptography"
-  ];
-
   dependencies = [
     attrs
     cmarkgfm
@@ -92,7 +71,10 @@ buildPythonPackage (finalAttrs: {
     python-frontmatter
     requests
     ruamel-yaml
+    securesystemslib
+    rfc8785
   ]
+  ++ securesystemslib.optional-dependencies.crypto
   ++ pydantic.optional-dependencies.email;
 
   nativeCheckInputs = [
@@ -106,6 +88,7 @@ buildPythonPackage (finalAttrs: {
     "test_import_from_url"
     "test_import_from_nist"
     "test_remote_profile_relative_cat"
+    "test_ssp_generate_missing_profile_param_value_origin_regression"
 
     # AssertionError
     "test_profile_generate_assemble_rev_5"
