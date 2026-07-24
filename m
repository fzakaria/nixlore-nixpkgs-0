From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.problems: regenerate all the test fixtures
Date: Fri, 24 Jul 2026 09:48:57 +0000
Message-ID: <545182.patch.9db143589917@nixpkgs.nixlore.dev>
In-Reply-To: <545182@nixpkgs.nixlore.dev>
References: <545182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545182/commits/9db1435899174136aef4532c13abd43a5aa7fdbe
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This drops the stack trace truncated marker from all the fixtures as
those aren't reliable. What we care about is the exact error message
and not the stack traces.
---
 .../cases/allow-broken-predicate-mismatch/expected-stderr       | 2 --
 pkgs/test/problems/cases/broken-manual/expected-stderr          | 2 --
 pkgs/test/problems/cases/broken/expected-stderr                 | 2 --
 .../expected-stderr                                             | 2 --
 .../problems/cases/deprecated-and-removal-error/expected-stderr | 2 --
 pkgs/test/problems/cases/deprecated-error/expected-stderr       | 2 --
 pkgs/test/problems/cases/invalid-kind-error/expected-stderr     | 2 --
 pkgs/test/problems/cases/maintainerless-error/expected-stderr   | 2 --
 pkgs/test/problems/cases/no-message/expected-stderr             | 2 --
 pkgs/test/problems/cases/non-attrs-problem/expected-stderr      | 2 --
 pkgs/test/problems/cases/package-name-matcher/expected-stderr   | 2 --
 pkgs/test/problems/cases/problem-urls/expected-stderr           | 2 --
 pkgs/test/problems/cases/removal-error/expected-stderr          | 2 --
 pkgs/test/problems/cases/removal-twice-error/expected-stderr    | 2 --
 14 files changed, 28 deletions(-)

diff --git a/pkgs/test/problems/cases/allow-broken-predicate-mismatch/expected-stderr b/pkgs/test/problems/cases/allow-broken-predicate-mismatch/expected-stderr
index c57089a678f6..bc80a42499f9 100644
--- a/pkgs/test/problems/cases/allow-broken-predicate-mismatch/expected-stderr
+++ b/pkgs/test/problems/cases/allow-broken-predicate-mismatch/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:16 because it has problems:
 - broken: This package is broken.
 
diff --git a/pkgs/test/problems/cases/broken-manual/expected-stderr b/pkgs/test/problems/cases/broken-manual/expected-stderr
index d16295c414f5..b613a9048959 100644
--- a/pkgs/test/problems/cases/broken-manual/expected-stderr
+++ b/pkgs/test/problems/cases/broken-manual/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:12 because it has problems:
 - broken: This package is broken because horse.
 
diff --git a/pkgs/test/problems/cases/broken/expected-stderr b/pkgs/test/problems/cases/broken/expected-stderr
index 010f4776b2f5..46d5b76e1237 100644
--- a/pkgs/test/problems/cases/broken/expected-stderr
+++ b/pkgs/test/problems/cases/broken/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:12 because it has problems:
 - broken: This package is broken.
 
diff --git a/pkgs/test/problems/cases/deprecated-and-removal-and-maintainerless-error/expected-stderr b/pkgs/test/problems/cases/deprecated-and-removal-and-maintainerless-error/expected-stderr
index 35fc25e10a98..74a6a2461d6a 100644
--- a/pkgs/test/problems/cases/deprecated-and-removal-and-maintainerless-error/expected-stderr
+++ b/pkgs/test/problems/cases/deprecated-and-removal-and-maintainerless-error/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:18 because it has problems:
 - deprecated: Package is deprecated and replaced by b.
 - maintainerless: This package has no declared maintainer, i.e. an empty `meta.maintainers` and `meta.teams` attribute.
diff --git a/pkgs/test/problems/cases/deprecated-and-removal-error/expected-stderr b/pkgs/test/problems/cases/deprecated-and-removal-error/expected-stderr
index f23f10373fc3..be1e767e9df0 100644
--- a/pkgs/test/problems/cases/deprecated-and-removal-error/expected-stderr
+++ b/pkgs/test/problems/cases/deprecated-and-removal-error/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:16 because it has problems:
 - deprecated: Package is deprecated and replaced by b
 - removal: Package will be removed
diff --git a/pkgs/test/problems/cases/deprecated-error/expected-stderr b/pkgs/test/problems/cases/deprecated-error/expected-stderr
index 6eba972e8775..70cdebe0b7a9 100644
--- a/pkgs/test/problems/cases/deprecated-error/expected-stderr
+++ b/pkgs/test/problems/cases/deprecated-error/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:15 because it has problems:
 - deprecated: Package is deprecated and replaced by b
 
diff --git a/pkgs/test/problems/cases/invalid-kind-error/expected-stderr b/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
index 0d7cb8f874b6..ebe1432f027a 100644
--- a/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
+++ b/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
@@ -1,4 +1,2 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:11 because it has an invalid meta attrset:
   - a.meta.problems.invalid: Problem kind invalid, inferred from the problem name, is invalid; expected enum<broken,deprecated,maintainerless,removal>. You can specify an explicit problem kind with `a.meta.problems.invalid.kind`
diff --git a/pkgs/test/problems/cases/maintainerless-error/expected-stderr b/pkgs/test/problems/cases/maintainerless-error/expected-stderr
index 9d98ce9e40fb..2a8d39e7438c 100644
--- a/pkgs/test/problems/cases/maintainerless-error/expected-stderr
+++ b/pkgs/test/problems/cases/maintainerless-error/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:16 because it has problems:
 - maintainerless: This package has no declared maintainer, i.e. an empty `meta.maintainers` and `meta.teams` attribute.
 
diff --git a/pkgs/test/problems/cases/no-message/expected-stderr b/pkgs/test/problems/cases/no-message/expected-stderr
index d40bf1e17280..c8e45b18928c 100644
--- a/pkgs/test/problems/cases/no-message/expected-stderr
+++ b/pkgs/test/problems/cases/no-message/expected-stderr
@@ -1,4 +1,2 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:20 because it has an invalid meta attrset:
   - a.meta.problems.removal: `.message` not specified
diff --git a/pkgs/test/problems/cases/non-attrs-problem/expected-stderr b/pkgs/test/problems/cases/non-attrs-problem/expected-stderr
index f4abb09ff994..3e9b4e2564c7 100644
--- a/pkgs/test/problems/cases/non-attrs-problem/expected-stderr
+++ b/pkgs/test/problems/cases/non-attrs-problem/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:19 because it has an invalid meta attrset:
   - a.meta.problems.florp: Invalid value; expected attrs, got
     true
diff --git a/pkgs/test/problems/cases/package-name-matcher/expected-stderr b/pkgs/test/problems/cases/package-name-matcher/expected-stderr
index 9e38189c515f..9bc8e8cfecca 100644
--- a/pkgs/test/problems/cases/package-name-matcher/expected-stderr
+++ b/pkgs/test/problems/cases/package-name-matcher/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Failed assertions:
 - There is a problems.matchers with `package = "a"` and `name = "b". Use the following instead:
   problems.handlers.a.b = "error";
diff --git a/pkgs/test/problems/cases/problem-urls/expected-stderr b/pkgs/test/problems/cases/problem-urls/expected-stderr
index e27b57297ef0..e554aef7ee7b 100644
--- a/pkgs/test/problems/cases/problem-urls/expected-stderr
+++ b/pkgs/test/problems/cases/problem-urls/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:20 because it has problems:
 - removal: Removed because of XYZ. (https://example.com, https://anotherexample.com)
 
diff --git a/pkgs/test/problems/cases/removal-error/expected-stderr b/pkgs/test/problems/cases/removal-error/expected-stderr
index 9d60a973e552..cf980c448617 100644
--- a/pkgs/test/problems/cases/removal-error/expected-stderr
+++ b/pkgs/test/problems/cases/removal-error/expected-stderr
@@ -1,5 +1,3 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:13 because it has problems:
 - removal: This package has been abandoned upstream and will be removed.
 
diff --git a/pkgs/test/problems/cases/removal-twice-error/expected-stderr b/pkgs/test/problems/cases/removal-twice-error/expected-stderr
index 86177f4c31f4..42c744902c02 100644
--- a/pkgs/test/problems/cases/removal-twice-error/expected-stderr
+++ b/pkgs/test/problems/cases/removal-twice-error/expected-stderr
@@ -1,4 +1,2 @@
-(stack trace truncated; use '--show-trace' to show the full, detailed trace)
-
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:12 because it has an invalid meta attrset:
   - a.meta.problems: Problem kind removal should be unique, but is used for these problems: removal, removal2
