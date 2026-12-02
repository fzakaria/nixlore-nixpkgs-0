From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv/problems: add problems.removalTreewide for large-scale removals
Date: Wed, 02 Dec 2026 14:37:52 +0000
Message-ID: <596644.patch.5e5386927d53@nixpkgs.nixlore.dev>
In-Reply-To: <596644@nixpkgs.nixlore.dev>
References: <596644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596644/commits/5e5386927d53cf53a49ae2e03ba5c04f52f7700d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

many large-scale removals (e.g. pcre, fuse2, gtk2) require changes to
many many packages, which are too much for one or a few contributors to
triage, as the `removal` kind currently requires. in practice, this
leads to users either getting no notification for breakage, or misuse of
other systems (see the current abuse of `problems.broken` for gtk2).
this initializes a `removalTreewide` kind which is allowed for use in
nixpkgs for this style of migration, while the existing `removal` kind
still requires full marking of dependents.

this is not an ideal solution, as one would hope we would only ever need
to contact package maintainers for these changes. however, maintainers
are not always responsive or listed at all, and evaluation warnings are
the best mechanism we have at present for surfacing these issues to the
users who are most likely to be affected.
---
 doc/using/configuration.chapter.md            |  1 +
 pkgs/stdenv/generic/problems.nix              |  6 ++++++
 .../cases/invalid-kind-error/expected-stderr  |  2 +-
 .../cases/removalTreewide-error/default.nix   | 21 +++++++++++++++++++
 .../removalTreewide-error/expected-stderr     | 14 +++++++++++++
 .../cases/removalTreewide-ignore/default.nix  | 21 +++++++++++++++++++
 .../removalTreewide-ignore/expected-stderr    |  1 +
 .../cases/removalTreewide-warn/default.nix    | 19 +++++++++++++++++
 .../removalTreewide-warn/expected-stderr      |  2 ++
 pkgs/top-level/config.nix                     |  4 ++++
 10 files changed, 90 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/test/problems/cases/removalTreewide-error/default.nix
 create mode 100644 pkgs/test/problems/cases/removalTreewide-error/expected-stderr
 create mode 100644 pkgs/test/problems/cases/removalTreewide-ignore/default.nix
 create mode 100644 pkgs/test/problems/cases/removalTreewide-ignore/expected-stderr
 create mode 100644 pkgs/test/problems/cases/removalTreewide-warn/default.nix
 create mode 100644 pkgs/test/problems/cases/removalTreewide-warn/expected-stderr

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 262fd04e4a22..0d89a894ff5e 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -214,6 +214,7 @@ Not all kinds can be manually specified in `meta.problems`, and some kinds can e
 Currently, the following problem kinds are known (with more reserved to be added in the future):
 
 - "removal": The package is planned to be removed some time in the future. Unique.
+- "removalTreewide": The package is planned to be removed some time in the future as part of a large-scale migration, and its dependents need to be migrated away or removed. Unique.
 - "deprecated": The package relies on software which has reached its end of life.
 - "maintainerless": Automatically generated for packages with `meta.maintainers == []`. Unique, not manually specifiable.
 - "broken": Automatically generated for packages with `meta.broken = true`.
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index ae2ef4a59e22..f0d5e2c048a7 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -127,6 +127,12 @@ rec {
       nixpkgsInternalUseAllowed = false;
       automatic = null;
     };
+    removalTreewide = {
+      manualAllowed = true;
+      isUnique = true;
+      nixpkgsInternalUseAllowed = true;
+      automatic = null;
+    };
     deprecated = {
       manualAllowed = true;
       isUnique = false;
diff --git a/pkgs/test/problems/cases/invalid-kind-error/expected-stderr b/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
index ebe1432f027a..1800260e5017 100644
--- a/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
+++ b/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
@@ -1,2 +1,2 @@
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:11 because it has an invalid meta attrset:
-  - a.meta.problems.invalid: Problem kind invalid, inferred from the problem name, is invalid; expected enum<broken,deprecated,maintainerless,removal>. You can specify an explicit problem kind with `a.meta.problems.invalid.kind`
+  - a.meta.problems.invalid: Problem kind invalid, inferred from the problem name, is invalid; expected enum<broken,deprecated,maintainerless,removal,removalTreewide>. You can specify an explicit problem kind with `a.meta.problems.invalid.kind`
diff --git a/pkgs/test/problems/cases/removalTreewide-error/default.nix b/pkgs/test/problems/cases/removalTreewide-error/default.nix
new file mode 100644
index 000000000000..1b3179cb9caa
--- /dev/null
+++ b/pkgs/test/problems/cases/removalTreewide-error/default.nix
@@ -0,0 +1,21 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      problems.handlers.to-be-removed.removalTreewide = "error";
+    };
+  };
+
+  to-be-removed = pkgs.stdenvNoCC.mkDerivation {
+    pname = "to-be-removed";
+    version = "0";
+    meta.problems.removalTreewide.message = "Package to be removed.";
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "leaf";
+  version = "0";
+  buildInputs = [ to-be-removed ];
+}
diff --git a/pkgs/test/problems/cases/removalTreewide-error/expected-stderr b/pkgs/test/problems/cases/removalTreewide-error/expected-stderr
new file mode 100644
index 000000000000..157439bde254
--- /dev/null
+++ b/pkgs/test/problems/cases/removalTreewide-error/expected-stderr
@@ -0,0 +1,14 @@
+error: Refusing to evaluate package 'to-be-removed-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:13 because it has problems:
+- removalTreewide: Package to be removed.
+
+See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
+To allow evaluation regardless, use:
+- Nixpkgs import: import nixpkgs { config = <below code>; }
+- NixOS: nixpkgs.config = <below code>;
+- nix-* commands: Put below code in ~/.config/nixpkgs/config.nix
+
+  {
+    problems.handlers = {
+      to-be-removed.removalTreewide = "warn"; # or "ignore"
+    };
+  }
diff --git a/pkgs/test/problems/cases/removalTreewide-ignore/default.nix b/pkgs/test/problems/cases/removalTreewide-ignore/default.nix
new file mode 100644
index 000000000000..880ab5e8905c
--- /dev/null
+++ b/pkgs/test/problems/cases/removalTreewide-ignore/default.nix
@@ -0,0 +1,21 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      problems.handlers.to-be-removed.removalTreewide = "ignore";
+    };
+  };
+
+  to-be-removed = pkgs.stdenvNoCC.mkDerivation {
+    pname = "to-be-removed";
+    version = "0";
+    meta.problems.removalTreewide.message = "Package to be removed.";
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "leaf";
+  version = "0";
+  buildInputs = [ to-be-removed ];
+}
diff --git a/pkgs/test/problems/cases/removalTreewide-ignore/expected-stderr b/pkgs/test/problems/cases/removalTreewide-ignore/expected-stderr
new file mode 100644
index 000000000000..c255c1d5a32b
--- /dev/null
+++ b/pkgs/test/problems/cases/removalTreewide-ignore/expected-stderr
@@ -0,0 +1 @@
+warning: you did not specify '--add-root'; the result might be removed by the garbage collector
diff --git a/pkgs/test/problems/cases/removalTreewide-warn/default.nix b/pkgs/test/problems/cases/removalTreewide-warn/default.nix
new file mode 100644
index 000000000000..d48b9a86b0f4
--- /dev/null
+++ b/pkgs/test/problems/cases/removalTreewide-warn/default.nix
@@ -0,0 +1,19 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = { };
+  };
+
+  to-be-removed = pkgs.stdenvNoCC.mkDerivation {
+    pname = "to-be-removed";
+    version = "0";
+    meta.problems.removalTreewide.message = "Package to be removed.";
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "leaf";
+  version = "0";
+  buildInputs = [ to-be-removed ];
+}
diff --git a/pkgs/test/problems/cases/removalTreewide-warn/expected-stderr b/pkgs/test/problems/cases/removalTreewide-warn/expected-stderr
new file mode 100644
index 000000000000..52d64e7015dd
--- /dev/null
+++ b/pkgs/test/problems/cases/removalTreewide-warn/expected-stderr
@@ -0,0 +1,2 @@
+evaluation warning: Package 'to-be-removed-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:11 has the following problem: removalTreewide: Package to be removed. See https://nixos.org/manual/nixpkgs/unstable#sec-problems
+warning: you did not specify '--add-root'; the result might be removed by the garbage collector
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4fc6dea92528..8bea035bae97 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -559,6 +559,10 @@ in
         kind = "removal";
         handler = "warn";
       }
+      {
+        kind = "removalTreewide";
+        handler = "warn";
+      }
       (lib.mkIf (lib.elem "maintainerless" config.showDerivationWarnings) {
         kind = "maintainerless";
         handler = "warn";
