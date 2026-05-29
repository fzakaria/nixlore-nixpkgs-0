From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] unittestCheckHook: take enabledTestPaths when dontUseUnittestDiscover == true
Date: Fri, 29 May 2026 05:29:08 +0000
Message-ID: <525430.patch.5708e472ef5c@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/5708e472ef5c970eaaf96f577f1ce067abbe00e1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-code: claude-opus-5.5, claude-sonnet-5 (for debugging)
---
 doc/languages-frameworks/python.section.md    | 34 ++++++++++++++++++-
 doc/release-notes/rl-2611.section.md          |  4 +++
 .../python/hooks/unittest-check-hook.sh       | 30 ++++++++++++++++
 3 files changed, 67 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index da39ccbc292c..187b0c6dddb0 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1617,7 +1617,7 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
 #### Using unittestCheckHook {#using-unittestcheckhook}
 
-`unittestCheckHook` is a hook which will set up (or configure) a [`checkPhase`](#ssec-check-phase) to run `python -m unittest discover`:
+`unittestCheckHook` is a hook which will set up (or configure) a [`checkPhase`](#ssec-check-phase) to run either `python -m unittest discover` or `python -m unittest`:
 
 ```nix
 {
@@ -1631,6 +1631,27 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 }
 ```
 
+```nix
+{
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  dontUseUnittestDiscover = true;
+
+  enabledTestPaths = [
+    "tests/test_a1.py"
+    "tests/test_b*.py"
+    "tests.test_c1"
+    "tests.test_c2.TestClass1"
+    "tests.test_c2.TestClass2.test_method1"
+    "tests.test_d1.test_function1"
+  ];
+
+  unittestFlags = [
+    "-v"
+  ];
+}
+```
+
 `unittestCheckHook` recognizes the following attributes:
 
 `dontUseUnittestCheck` (boolean, default to `false`)
@@ -1655,6 +1676,17 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
 : Additional flags to append to the `python3 -m unittest` command.
 
+Without `unittest discover`:
+
+`enabledTestPaths` (non-empty list of strings, required)
+
+: A list of paths, path globs or importable module/function/class/method identifiers to discover tests in.
+
+  Path globs will be expanded before appending to the `python3 -m unittest` command.
+  A path glob that matches no paths results in build failure.
+
+  `enabledTestPaths` must be a non-empty list when `dontUseUnittestDiscover == true`, as plain `python3 -m unittest` is equivalent to `python3 -m unittest discover`.
+
 `pytest` supports test cases defined for `unittest`, making it possible to use `pytestCheckHook` instead of `unittestCheckHook` for additional features such as fine-grained test selection, but with the following caveats:
 - There are subtle difference between the behaviour of `pytest` and `unittest`.
   For example, the default filename pattern for `unittest` is `test*.py`, while `pytest` defaults to `test_*.py` or `*_test.py`.
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 4f84ab38b9ad..a88dd6677735 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -389,6 +389,10 @@
 
 - `python3Packages.unittestCheckHook` recognises a new attribute  `dontUseUnittestDiscover` to opt out unittest's test file discovery.
 
+- `python3Packages.unittestCheckHook` recognises the following new attributes for structural flags specification:
+  - When `dontUseUnittestDiscover == true`:
+    - `enabledTestPaths` (required)
+
 - `nextcloud35`: Added for the Nextcloud 35 major release.
 
   See https://nextcloud.com/blog/nextcloud-hub26-summer/ for more details on the new major version.
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 61c396ff841f..617fe123e672 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -12,6 +12,36 @@ unittestCheckPhase() {
   if [[ -z "${dontUseUnittestDiscover-}" ]]; then
     # The `discover` sub-command must precede any other command-line argument.
     flagsArray+=("discover")
+
+  else
+
+    # Process enabledTestPaths
+    if [[ -z "${enabledTestPaths[*]-}" ]]; then
+      echo "ERROR: unittestCheckHook: expect non-empty enabledTestPaths when dontUseUnittestDiscover == true" >&2
+      return 1
+    fi
+    local _enabledTestPaths_Array=() _enabledTestPaths_Expanded
+    concatTo _enabledTestPaths_Array enabledTestPaths
+    _enabledTestPaths_Expanded=$(
+      @pythonCheckInterpreter@ - "${_enabledTestPaths_Array[@]}" <<EOF
+import glob
+import sys
+for path_glob in sys.argv[1:]:
+    if not len(path_glob):
+        sys.exit("ERROR: unittestCheckHook: enabledTestPaths: got an empty element.")
+    if not any(c in path_glob for c in ("*", "?", "[", "]")):
+        print(path_glob)
+        continue
+    path_expanded = sorted(glob.glob(path_glob))
+    if not len(path_expanded):
+        sys.exit("ERROR: unittestCheckHook: enabledTestPaths: glob '{}' matches no paths.".format(path_glob))
+    for path in path_expanded:
+        print(path)
+EOF
+    ) || return 1
+    readarray -t -O"${#flagsArray[@]}" flagsArray <<< "$_enabledTestPaths_Expanded"
+    unset _enabledTestPaths_Expanded _enabledTestPaths_Array
+
   fi
 
   if [[ -n "${enabledTests[*]-}" ]]; then
