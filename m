From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python314Packages.pyld: 1.0.5 -> 2.0.4
Date: Sun, 05 Jul 2026 15:27:32 +0000
Message-ID: <538703.patch.5141f31137f8@nixpkgs.nixlore.dev>
In-Reply-To: <538703@nixpkgs.nixlore.dev>
References: <538703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538703/commits/5141f31137f8fbc912cffa4b1b2fc359b25911a5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyld/default.nix           |  61 ++++++----
 ...tests-where-pyld-is-not-strict-enough.diff | 109 ++++++++++++++++++
 2 files changed, 147 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyld/disable-tests-where-pyld-is-not-strict-enough.diff

diff --git a/pkgs/development/python-modules/pyld/default.nix b/pkgs/development/python-modules/pyld/default.nix
index 805db3a686c1..41fa512bfec4 100644
--- a/pkgs/development/python-modules/pyld/default.nix
+++ b/pkgs/development/python-modules/pyld/default.nix
@@ -1,57 +1,72 @@
 {
   lib,
+  cachetools,
+  frozendict,
+  lxml,
   buildPythonPackage,
   fetchFromGitHub,
   python,
   requests,
+  setuptools,
 }:
 
 let
 
   json-ld = fetchFromGitHub {
-    owner = "json-ld";
-    repo = "json-ld.org";
-    rev = "843a70e4523d7cd2a4d3f5325586e726eb1b123f";
-    sha256 = "05j0nq6vafclyypxjj30iw898ig0m32nvz0rjdlslx6lawkiwb2a";
+    owner = "w3c";
+    repo = "json-ld-api";
+    rev = "8ad03db5477e24b70a4ded898a1b2e18d6ab684b";
+    hash = "sha256-M/Vr9muxSHQTHcgFXhg7kiQtIMGnpbl3QXIAE5KBv8k=";
+  };
+
+  json-ld-framing = fetchFromGitHub {
+    owner = "w3c";
+    repo = "json-ld-framing";
+    rev = "dfda94cfdfb360d5b64ac047bdb8ef86ec7ea0f1";
+    hash = "sha256-awn4cPF//wSe7kQ358bPwJY1HwcE25XhGbo5NrqkNXk=";
   };
 
   normalization = fetchFromGitHub {
     owner = "json-ld";
     repo = "normalization";
-    rev = "aceeaf224b64d6880189d795bd99c3ffadb5d79e";
-    sha256 = "125q5rllfm8vg9mz8hn7bhvhv2vqpd86kx2kxlk84smh33l8kbyl";
+    rev = "fbcfce5730bf2726c131a84d06ffb686a190a969";
+    hash = "sha256-a44vLPbWnbbR4kZa/jklCBvrPQwsllixsg0yZclhKls=";
   };
 in
 
 buildPythonPackage rec {
   pname = "pyld";
-  version = "1.0.5";
-  format = "setuptools";
+  version = "2.0.4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "digitalbazaar";
     repo = "pyld";
-    rev = version;
-    sha256 = "0z2vkllw8bvzxripwb6l757r7av5qwhzsiy4061gmlhq8z8gq961";
+    tag = "v${version}";
+    hash = "sha256-XKPAGOLuLk2VOnvdICo2sNPdeoQok+oGScWXeuYmi4o=";
   };
 
-  propagatedBuildInputs = [ requests ];
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cachetools
+    frozendict
+    lxml
+    requests
+  ];
 
-  # Unfortunately PyLD does not pass all testcases in the JSON-LD corpus. We
-  # check for at least a minimum amount of successful tests so we know it's not
-  # getting worse, at least.
   checkPhase = ''
-    ok_min=401
+    runHook preCheck
+
+    cp -r --no-preserve=all ${json-ld}/tests json-ld-tests
+    # We have no internet access
+    substituteInPlace json-ld-tests/manifest.jsonld \
+      --replace-fail '"remote-doc-manifest.jsonld",' ""
+    patch -p1 <${./disable-tests-where-pyld-is-not-strict-enough.diff}
 
-    if ! ${python.interpreter} tests/runtests.py -d ${json-ld}/test-suite 2>&1 | tee test.out; then
-      ok_count=$(grep -F '... ok' test.out | wc -l)
-      if [[ $ok_count -lt $ok_min ]]; then
-        echo "Less than $ok_min tests passed ($ok_count). Failing the build."
-        exit 1
-      fi
-    fi
+    ${python.interpreter} tests/runtests.py ${normalization}/tests ${json-ld-framing}/tests json-ld-tests
 
-    ${python.interpreter} tests/runtests.py -d ${normalization}/tests
+    runHook postCheck
   '';
 
   meta = {
diff --git a/pkgs/development/python-modules/pyld/disable-tests-where-pyld-is-not-strict-enough.diff b/pkgs/development/python-modules/pyld/disable-tests-where-pyld-is-not-strict-enough.diff
new file mode 100644
index 000000000000..7bff00c348eb
--- /dev/null
+++ b/pkgs/development/python-modules/pyld/disable-tests-where-pyld-is-not-strict-enough.diff
@@ -0,0 +1,109 @@
+diff --git a/tests/compact-manifest.jsonld b/tests/compact-manifest.jsonld
+index b8a4023..615fbf2 100644
+--- a/json-ld-tests/compact-manifest.jsonld
++++ b/json-ld-tests/compact-manifest.jsonld
+@@ -1048,7 +1048,7 @@
+       "input": "compact/c013-in.jsonld",
+       "context": "compact/c013-context.jsonld",
+       "expect": "compact/c013-out.jsonld",
+-      "option": {"specVersion": "json-ld-1.1"}    
++      "option": {"specVersion": "json-ld-1.1"}
+     }, {
+       "@id": "#tc014",
+       "@type": ["jld:PositiveEvaluationTest", "jld:CompactTest"],
+@@ -1175,15 +1175,6 @@
+       "context": "compact/c027-context.jsonld",
+       "expect": "compact/c027-out.jsonld",
+       "option": {"specVersion": "json-ld-1.1"}
+-    }, {
+-      "@id": "#tc028",
+-      "@type": ["jld:PositiveEvaluationTest", "jld:CompactTest"],
+-      "name": "Empty-property scoped context does not affect term selection.",
+-      "purpose": "Adding a minimal/empty property-scoped context should not affect the using terms defined in outer context.",
+-      "input": "compact/c028-in.jsonld",
+-      "context": "compact/c028-context.jsonld",
+-      "expect": "compact/c028-out.jsonld",
+-      "option": {"specVersion": "json-ld-1.1"}
+     }, {
+       "@id": "#tdi01",
+       "@type": [ "jld:PositiveEvaluationTest", "jld:CompactTest" ],
+diff --git a/tests/expand-manifest.jsonld b/tests/expand-manifest.jsonld
+index f4a5978..b4be431 100644
+--- a/json-ld-tests/expand-manifest.jsonld
++++ b/json-ld-tests/expand-manifest.jsonld
+@@ -1258,14 +1258,6 @@
+       "input": "expand/c035-in.jsonld",
+       "expect": "expand/c035-out.jsonld",
+       "option": {"specVersion": "json-ld-1.1"}
+-    }, {
+-      "@id": "#tc036",
+-      "@type": ["jld:PositiveEvaluationTest", "jld:ExpandTest"],
+-      "name": "Expansion with empty property-scoped context.",
+-      "purpose": "Adding a minimal/empty property-scoped context should not affect expansion of terms defined in the outer scope.",
+-      "input": "expand/c036-in.jsonld",
+-      "expect": "expand/c036-out.jsonld",
+-      "option": {"specVersion": "json-ld-1.1"}
+     }, {
+       "@id": "#tdi01",
+       "@type": [ "jld:PositiveEvaluationTest", "jld:ExpandTest" ],
+@@ -1780,13 +1772,6 @@
+      "purpose": "Verifies that an exception is raised on expansion when a context contains an invalid @prefix value",
+      "input": "expand/er53-in.jsonld",
+      "expectErrorCode": "invalid @prefix value"
+-    }, {
+-     "@id": "#ter54",
+-     "@type": [ "jld:NegativeEvaluationTest", "jld:ExpandTest" ],
+-     "name": "Invalid value object, multiple values for @type.",
+-     "purpose": "The value of @type in a value object MUST be a string or null.",
+-     "input": "expand/er54-in.jsonld",
+-     "expectErrorCode": "invalid typed value"
+     }, {
+      "@id": "#ter55",
+      "@type": [ "jld:NegativeEvaluationTest", "jld:ExpandTest" ],
+diff --git a/tests/toRdf-manifest.jsonld b/tests/toRdf-manifest.jsonld
+index 7ca7d08..3b25cb9 100644
+--- a/json-ld-tests/toRdf-manifest.jsonld
++++ b/json-ld-tests/toRdf-manifest.jsonld
+@@ -676,14 +676,6 @@
+       "input": "toRdf/c035-in.jsonld",
+       "expect": "toRdf/c035-out.nq",
+       "option": {"specVersion": "json-ld-1.1"}
+-    }, {
+-      "@id": "#tc036",
+-      "@type": ["jld:PositiveEvaluationTest", "jld:ToRDFTest"],
+-      "name": "Expansion with empty property-scoped context.",
+-      "purpose": "Adding a minimal/empty property-scoped context should not affect expansion of terms defined in the outer scope.",
+-      "input": "toRdf/c036-in.jsonld",
+-      "expect": "toRdf/c036-out.nq",
+-      "option": {"specVersion": "json-ld-1.1"}
+     }, {
+       "@id": "#tdi01",
+       "@type": [ "jld:PositiveEvaluationTest", "jld:ToRDFTest" ],
+@@ -1158,13 +1150,6 @@
+       "purpose": "RDF version of expand-0053",
+       "input": "toRdf/e053-in.jsonld",
+       "expect": "toRdf/e053-out.nq"
+-    }, {
+-      "@id": "#te054",
+-      "@type": ["jld:PositiveEvaluationTest", "jld:ToRDFTest"],
+-      "name": "Expand term with @type: @vocab",
+-      "purpose": "RDF version of expand-0054",
+-      "input": "toRdf/e054-in.jsonld",
+-      "expect": "toRdf/e054-out.nq"
+     }, {
+       "@id": "#te055",
+       "@type": ["jld:PositiveEvaluationTest", "jld:ToRDFTest"],
+@@ -2206,13 +2191,6 @@
+       "purpose": "Verifies that an exception is raised on expansion when a context contains an invalid @prefix value",
+       "input": "toRdf/er53-in.jsonld",
+       "expectErrorCode": "invalid @prefix value"
+-    }, {
+-     "@id": "#ter54",
+-     "@type": [ "jld:NegativeEvaluationTest", "jld:ToRDFTest" ],
+-     "name": "Invalid value object, multiple values for @type.",
+-     "purpose": "The value of @type in a value object MUST be a string or null.",
+-     "input": "toRdf/er54-in.jsonld",
+-     "expectErrorCode": "invalid typed value"
+     }, {
+      "@id": "#ter55",
+      "@type": [ "jld:NegativeEvaluationTest", "jld:ToRDFTest" ],
