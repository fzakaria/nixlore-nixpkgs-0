From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/problems: add problems.licenseless
Date: Sat, 14 Nov 2026 19:31:57 +0000
Message-ID: <588311.patch.38d33f5ee470@nixpkgs.nixlore.dev>
In-Reply-To: <588311@nixpkgs.nixlore.dev>
References: <588311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588311/commits/38d33f5ee470b193ab3cce83f25671eb6401677f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/using/configuration.chapter.md             |  1 +
 pkgs/stdenv/generic/problems.nix               | 12 ++++++++++++
 .../cases/invalid-kind-error/expected-stderr   |  2 +-
 .../cases/licenseless-error/default.nix        | 18 ++++++++++++++++++
 .../cases/licenseless-error/expected-stderr    | 14 ++++++++++++++
 .../cases/licenseless-ignore/default.nix       | 17 +++++++++++++++++
 .../cases/licenseless-ignore/expected-stderr   |  1 +
 .../cases/licenseless-warn/default.nix         | 18 ++++++++++++++++++
 .../cases/licenseless-warn/expected-stderr     |  2 ++
 .../problems/cases/problem-urls/default.nix    |  1 +
 .../cases/problem-urls/expected-stderr         |  2 +-
 11 files changed, 86 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/test/problems/cases/licenseless-error/default.nix
 create mode 100644 pkgs/test/problems/cases/licenseless-error/expected-stderr
 create mode 100644 pkgs/test/problems/cases/licenseless-ignore/default.nix
 create mode 100644 pkgs/test/problems/cases/licenseless-ignore/expected-stderr
 create mode 100644 pkgs/test/problems/cases/licenseless-warn/default.nix
 create mode 100644 pkgs/test/problems/cases/licenseless-warn/expected-stderr

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 262fd04e4a22..162ae0126019 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -215,6 +215,7 @@ Currently, the following problem kinds are known (with more reserved to be added
 
 - "removal": The package is planned to be removed some time in the future. Unique.
 - "deprecated": The package relies on software which has reached its end of life.
+- "licenseless": Automatically generated for packages with `meta.license == []`. Unique, not manually specifiable.
 - "maintainerless": Automatically generated for packages with `meta.maintainers == []`. Unique, not manually specifiable.
 - "broken": Automatically generated for packages with `meta.broken = true`.
 
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index ae2ef4a59e22..8ffed386302b 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -96,6 +96,18 @@ rec {
         value.message = "This package has no declared maintainer, i.e. an empty `meta.maintainers` and `meta.teams` attribute.";
       };
     };
+    licenseless = {
+      manualAllowed = false;
+      isUnique = false;
+      nixpkgsInternalUseAllowed = true;
+      automatic = {
+        condition =
+          # Just like maintainerless, we detect actual packages by checking for FODs and meta.description.
+          config: attrs:
+          (attrs.meta.license or [ ] == [ ]) && (!attrs ? outputHash) && (attrs ? meta.description);
+        value.message = "This package has no declared license, i.e. an empty `meta.license` attribute.";
+      };
+    };
     broken = {
       manualAllowed = true;
       isUnique = false;
diff --git a/pkgs/test/problems/cases/invalid-kind-error/expected-stderr b/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
index ebe1432f027a..77bb75f4703a 100644
--- a/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
+++ b/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
@@ -1,2 +1,2 @@
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:11 because it has an invalid meta attrset:
-  - a.meta.problems.invalid: Problem kind invalid, inferred from the problem name, is invalid; expected enum<broken,deprecated,maintainerless,removal>. You can specify an explicit problem kind with `a.meta.problems.invalid.kind`
+  - a.meta.problems.invalid: Problem kind invalid, inferred from the problem name, is invalid; expected enum<broken,deprecated,licenseless,maintainerless,removal>. You can specify an explicit problem kind with `a.meta.problems.invalid.kind`
diff --git a/pkgs/test/problems/cases/licenseless-error/default.nix b/pkgs/test/problems/cases/licenseless-error/default.nix
new file mode 100644
index 000000000000..096badbff25b
--- /dev/null
+++ b/pkgs/test/problems/cases/licenseless-error/default.nix
@@ -0,0 +1,18 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      problems.handlers = {
+        "a"."licenseless" = "error";
+      };
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.description = "Some package";
+  # meta.license = [ ];
+}
diff --git a/pkgs/test/problems/cases/licenseless-error/expected-stderr b/pkgs/test/problems/cases/licenseless-error/expected-stderr
new file mode 100644
index 000000000000..7c8f4cfc6537
--- /dev/null
+++ b/pkgs/test/problems/cases/licenseless-error/expected-stderr
@@ -0,0 +1,14 @@
+error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:16 because it has problems:
+- licenseless: This package has no declared license, i.e. an empty `meta.license` attribute.
+
+See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
+To allow evaluation regardless, use:
+- Nixpkgs import: import nixpkgs { config = <below code>; }
+- NixOS: nixpkgs.config = <below code>;
+- nix-* commands: Put below code in ~/.config/nixpkgs/config.nix
+
+  {
+    problems.handlers = {
+      a.licenseless = "warn"; # or "ignore"
+    };
+  }
diff --git a/pkgs/test/problems/cases/licenseless-ignore/default.nix b/pkgs/test/problems/cases/licenseless-ignore/default.nix
new file mode 100644
index 000000000000..c01e95b334af
--- /dev/null
+++ b/pkgs/test/problems/cases/licenseless-ignore/default.nix
@@ -0,0 +1,17 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      problems.handlers = {
+        "a"."licenseless" = "ignore";
+      };
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.license = [ ];
+}
diff --git a/pkgs/test/problems/cases/licenseless-ignore/expected-stderr b/pkgs/test/problems/cases/licenseless-ignore/expected-stderr
new file mode 100644
index 000000000000..c255c1d5a32b
--- /dev/null
+++ b/pkgs/test/problems/cases/licenseless-ignore/expected-stderr
@@ -0,0 +1 @@
+warning: you did not specify '--add-root'; the result might be removed by the garbage collector
diff --git a/pkgs/test/problems/cases/licenseless-warn/default.nix b/pkgs/test/problems/cases/licenseless-warn/default.nix
new file mode 100644
index 000000000000..de680338ac54
--- /dev/null
+++ b/pkgs/test/problems/cases/licenseless-warn/default.nix
@@ -0,0 +1,18 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      problems.handlers = {
+        "a"."licenseless" = "warn";
+      };
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.description = "Some package";
+  meta.license = [ ];
+}
diff --git a/pkgs/test/problems/cases/licenseless-warn/expected-stderr b/pkgs/test/problems/cases/licenseless-warn/expected-stderr
new file mode 100644
index 000000000000..94d65d22cad4
--- /dev/null
+++ b/pkgs/test/problems/cases/licenseless-warn/expected-stderr
@@ -0,0 +1,2 @@
+evaluation warning: Package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:16 has the following problem: licenseless: This package has no declared license, i.e. an empty `meta.license` attribute. See https://nixos.org/manual/nixpkgs/unstable#sec-problems
+warning: you did not specify '--add-root'; the result might be removed by the garbage collector
diff --git a/pkgs/test/problems/cases/problem-urls/default.nix b/pkgs/test/problems/cases/problem-urls/default.nix
index 1674e046caf9..6d19f4da78d1 100644
--- a/pkgs/test/problems/cases/problem-urls/default.nix
+++ b/pkgs/test/problems/cases/problem-urls/default.nix
@@ -17,6 +17,7 @@ pkgs.stdenvNoCC.mkDerivation {
   pname = "a";
   version = "0";
   meta.maintainers = [ "hello" ];
+  meta.license = [ pkgs.lib.licenses.bugroff ];
   meta.description = "Some package";
   meta.problems.removal = {
     message = "Removed because of XYZ.";
diff --git a/pkgs/test/problems/cases/problem-urls/expected-stderr b/pkgs/test/problems/cases/problem-urls/expected-stderr
index e554aef7ee7b..823dd35e0c12 100644
--- a/pkgs/test/problems/cases/problem-urls/expected-stderr
+++ b/pkgs/test/problems/cases/problem-urls/expected-stderr
@@ -1,4 +1,4 @@
-error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:20 because it has problems:
+error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:21 because it has problems:
 - removal: Removed because of XYZ. (https://example.com, https://anotherexample.com)
 
 See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
