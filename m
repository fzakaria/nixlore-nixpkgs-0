From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] unittestCheckHook: take structured attributes for discover flags
Date: Fri, 29 May 2026 05:29:09 +0000
Message-ID: <525430.patch.8c47241fd026@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/8c47241fd02695cf807b4eaf3069b0da00b2cbaa
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `dostUseUnittestDiscover == false`,
take the following attributes for the corresponding flags:
- `unittestStartDir` for `--start-directory` value
- `unittestFilePattern` for `--file-pattern` value
- `unittestTopDir` for `--top-level-directory` value
---
 doc/languages-frameworks/python.section.md    | 24 +++++++++++++++++--
 doc/release-notes/rl-2611.section.md          |  6 +++++
 .../python/hooks/unittest-check-hook.sh       | 13 ++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 187b0c6dddb0..06060901af2d 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1623,9 +1623,9 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 {
   nativeCheckInputs = [ unittestCheckHook ];
 
+  unittestStartDir = "tests";
+
   unittestFlags = [
-    "-s"
-    "tests"
     "-v"
   ];
 }
@@ -1676,6 +1676,26 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
 : Additional flags to append to the `python3 -m unittest` command.
 
+With `unittest discover`:
+
+`unittestStartDir` (string)
+
+: Directory to start test discovery.
+
+  The value will pass via `--start-directory` if specified non-empty, or `unittest` falls back to the current working directory (`.`).
+
+`unittestFilePattern` (string)
+
+: Glob pattern to match test files.
+
+  The value will pass via `--pattern` if specified non-empty, or `unittest` falls back to `test*.py`.
+
+`unittestTopDir` (string)
+
+: Top-level directory of the package to be tested.
+
+  The value will pass via `--top-level-directory` if specified non-empty.
+
 Without `unittest discover`:
 
 `enabledTestPaths` (non-empty list of strings, required)
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index a88dd6677735..3a877902998c 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -390,6 +390,12 @@
 - `python3Packages.unittestCheckHook` recognises a new attribute  `dontUseUnittestDiscover` to opt out unittest's test file discovery.
 
 - `python3Packages.unittestCheckHook` recognises the following new attributes for structural flags specification:
+  - When `dontUseUnittestDiscover == false`:
+    - `unittestStartDir`
+    - `unittestFilePattern`
+    - `unittestTopDir`
+    - `enabledTests`
+    - `disabledTests`
   - When `dontUseUnittestDiscover == true`:
     - `enabledTestPaths` (required)
 
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 617fe123e672..c9939f0313be 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -10,9 +10,22 @@ unittestCheckPhase() {
   local -a flagsArray=()
 
   if [[ -z "${dontUseUnittestDiscover-}" ]]; then
+
     # The `discover` sub-command must precede any other command-line argument.
     flagsArray+=("discover")
 
+    if [[ -n "${unittestStartDir-}" ]]; then
+      flagsArray+=(--start-directory="$unittestStartDir")
+    fi
+
+    if [[ -n "${unittestFilePattern-}" ]]; then
+      flagsArray+=(--pattern="$unittestFilePattern")
+    fi
+
+    if [[ -n "${unittestTopDir-}" ]]; then
+      flagsArray+=(--top-level-directory="$unittestTopDir")
+    fi
+
   else
 
     # Process enabledTestPaths
