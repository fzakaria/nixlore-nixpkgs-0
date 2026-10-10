From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildPythonPackage: add pythonEnv passthru test
Date: Sat, 10 Oct 2026 17:34:05 +0000
Message-ID: <572557.patch.ca2a5e494831@nixpkgs.nixlore.dev>
In-Reply-To: <572557@nixpkgs.nixlore.dev>
References: <572557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572557/commits/ca2a5e494831b7a4e9864f7b00814f877c66276a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing build time install checks do not cover a scenario where we
build full python environment, which would catch file collisions.

This change adds a new passthru test that does it for modules. It also
migrates existing packages where .tests pointed to a derivation to point
to an attrset. (Out of tree derivations will get a warning.)

Note: we could expand the test to do module imports. But not all modules
can be safely imported in a sandbox.

Assisted-by: Codex, GPT-6-Sol medium
---
 doc/languages-frameworks/python.section.md    | 11 ++++++++++
 doc/redirects.json                            |  3 +++
 .../python/mk-python-derivation.nix           | 20 ++++++++++++++++++-
 3 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index ecda096fd2a2..1332495f088c 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1540,6 +1540,17 @@ However, this is done in its own phase, and not dependent on whether [`doCheck =
 This can also be useful in verifying that the package doesn't assume commonly
 present packages (e.g. `setuptools`).
 
+#### Testing Python environment construction {#testing-python-environment-construction}
+
+`buildPythonPackage` adds a `passthru.tests.pythonEnv` test that builds a
+`python.withPackages` environment containing the package and its dependencies.
+This catches file collisions that `pythonImportsCheck` does not detect. It does
+not run Python or import modules, and runs separately from the package build.
+
+For example, run `nix-build -A python3Packages.requests.tests.pythonEnv` to check
+the environment for `requests`. Packages can override this test by defining
+their own `passthru.tests.pythonEnv`.
+
 #### Using pythonRelaxDepsHook {#using-pythonrelaxdepshook}
 
 It is common for upstream to specify a range of versions for its package
diff --git a/doc/redirects.json b/doc/redirects.json
index f4f514e35de3..0baa3d47ed12 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -4336,6 +4336,9 @@
   "using-pythonimportscheck": [
     "index.html#using-pythonimportscheck"
   ],
+  "testing-python-environment-construction": [
+    "index.html#testing-python-environment-construction"
+  ],
   "using-pythonrelaxdepshook": [
     "index.html#using-pythonrelaxdepshook"
   ],
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 9eb202996e14..3996340bb06e 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -434,7 +434,25 @@ lib.extendMkDerivation {
         ${if attrs ? stdenv then "__stdenvPythonCompatPos" else null} =
           builtins.unsafeGetAttrPos "stdenv" attrs;
       }
-      // attrs.passthru or { };
+      // attrs.passthru or { }
+      // {
+        tests =
+          let
+            tests = attrs.passthru.tests or { };
+            mergedTests =
+              optionalAttrs (isPythonModule finalAttrs.passthru) {
+                # Imports through PYTHONPATH do not detect file collisions in a combined environment.
+                pythonEnv = python.withPackages (_: [ finalAttrs.finalPackage ]);
+              }
+              // tests;
+          in
+          if isPythonModule finalAttrs.passthru && lib.isDerivation tests then
+            lib.warn
+              "${finalAttrs.name}: passthru.tests should be a set of named tests. Use passthru.tests.<name> for a single test derivation."
+              mergedTests
+          else
+            mergedTests;
+      };
 
       meta = {
         # default to python's platforms
