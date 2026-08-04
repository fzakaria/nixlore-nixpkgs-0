From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/40] stestrCheckHook: add stestrFlags
Date: Tue, 04 Aug 2026 21:31:33 +0000
Message-ID: <549305.patch.d8ac67d222a6@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/d8ac67d222a61559c6d93398f947d00896c5b9d0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md    | 31 ++++++++++++++++++-
 doc/redirects.json                            |  3 ++
 .../python/hooks/stestr-check-hook.sh         |  1 +
 3 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 3ad93703b9b7..4a8db80289fa 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -656,7 +656,7 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
 - `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
 - `setuptoolsBuildHook` to build a wheel using `setuptools`.
 - `sphinxHook` to build documentation and manpages using Sphinx.
-- `stestrCheckHook` to run tests with `stestr`.
+- `stestrCheckHook` to run tests with `stestr`. See [example usage](#using-stestrcheckhook).
 - `venvShellHook` to source a Python 3 `venv` at the `venvDir` location. A
   `venv` is created if it does not yet exist. `postVenvCreation` can be used to
   to run commands only after venv is first created.
@@ -1633,6 +1633,35 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
 `pytest` is compatible with `unittest`, so in most cases you can use `pytestCheckHook` instead.
 
+#### Using stestrCheckHook {#using-stestrcheckhook}
+
+`stestrCheckHook` is a hook which will set up (or configure) a [`checkPhase`](#ssec-check-phase) to run `python -m stestr run`:
+
+```nix
+{
+  nativeCheckInputs = [ stestrCheckHook ];
+
+  stestrFlags = [
+    "--test-path"
+    "tests"
+  ];
+}
+```
+
+`stestrCheckHook` recognizes the following attributes:
+
+`disabledTests`
+
+:   To specify test IDs to exclude, matched exactly (each entry is anchored as `^<id>$`).
+
+`disabledTestsRegex`
+
+:   To specify regular expressions of test IDs to exclude, matched unanchored.
+
+`stestrFlags`
+
+:   To append additional command-line arguments to `python -m stestr run`.
+
 #### Using sphinxHook {#using-sphinxhook}
 
 The `sphinxHook` is a helpful tool to build documentation and manpages
diff --git a/doc/redirects.json b/doc/redirects.json
index f349a294f71c..0bf223e00414 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -4369,6 +4369,9 @@
   "using-unittestcheckhook": [
     "index.html#using-unittestcheckhook"
   ],
+  "using-stestrcheckhook": [
+    "index.html#using-stestrcheckhook"
+  ],
   "using-sphinxhook": [
     "index.html#using-sphinxhook"
   ],
diff --git a/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
index f6db613b89d8..e5a07f2b48ae 100644
--- a/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
@@ -26,6 +26,7 @@ function stestrCheckPhase() {
         flagsArray+=(--exclude-regex "($(concatStringsSep "|" patterns))")
     fi
 
+    concatTo flagsArray stestrFlags
     echoCmd 'stestr flags' "${flagsArray[@]}"
     @pythonCheckInterpreter@ -m stestr run "${flagsArray[@]}"
 
