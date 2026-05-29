From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] unittestCheckHook: take enabledTests
Date: Fri, 29 May 2026 05:29:07 +0000
Message-ID: <525430.patch.8e5df4ca1f43@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/8e5df4ca1f43118dd604d8a55a987cc9dfa0720a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take the `enabledTests` attribute for `-k` values
---
 doc/languages-frameworks/python.section.md            |  8 ++++++++
 .../interpreters/python/hooks/unittest-check-hook.sh  | 11 +++++++++++
 2 files changed, 19 insertions(+)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index ead226661fc1..da39ccbc292c 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1643,6 +1643,14 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
   Default to `false` as most projects uses `pytest discover`.
 
+`enabledTests` (`null` or list of strings, default to `null`)
+
+: White-listed patterns (sub-strings or globs) to match the tests.
+  Each specified pattern is passed via the `-k` flag,
+  and will be matched against the fully qualified test method name as imported by the test loader.
+
+  The default value `null` opts out from the white-listing.
+
 `unittestFlags` (list, default to `[ ]`)
 
 : Additional flags to append to the `python3 -m unittest` command.
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 426932ba8b14..61c396ff841f 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -14,6 +14,17 @@ unittestCheckPhase() {
     flagsArray+=("discover")
   fi
 
+  if [[ -n "${enabledTests[*]-}" ]]; then
+    # Process enabledTests
+    local -a _patterns=()
+    concatTo _patterns enabledTests
+    local _pattern
+    for _pattern in "${_patterns[@]}"; do
+      flagsArray+=(-k"$_pattern")
+    done
+    unset _pattern _patterns
+  fi
+
   # Compatibility layer to the obsolete unittestFlagsArray
   eval "flagsArray+=(${unittestFlagsArray[*]-})"
 
