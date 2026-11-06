From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/stdenv/problems: match kind not problem name
Date: Fri, 06 Nov 2026 14:04:46 +0000
Message-ID: <584028.patch.b68597d1c4c6@nixpkgs.nixlore.dev>
In-Reply-To: <584028@nixpkgs.nixlore.dev>
References: <584028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584028/commits/b68597d1c4c63a12aaeb748ca5a8aee7061a3f22
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Always match the kind of the problem rather than the name. The kind
can be inferred from the name if the kind is absent but isn't
guaranteed to be the same. For example in the python package set a
dedicated problem name is used for the broken kind. The test included
in this commit is testing that.
---
 pkgs/stdenv/generic/check-meta.nix              |  2 +-
 .../cases/broken-different-name/default.nix     | 17 +++++++++++++++++
 .../cases/broken-different-name/expected-stderr | 14 ++++++++++++++
 3 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/test/problems/cases/broken-different-name/default.nix
 create mode 100644 pkgs/test/problems/cases/broken-different-name/expected-stderr

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 69a8583a23cd..42bffbc33de4 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -473,7 +473,7 @@ let
       teamsPosition = unsafeGetAttrPos "teams" (attrs.meta or { });
 
       problems = completeMetaProblems' attrs;
-      problemsGroupedByKind = groupBy (p: p.name) (
+      problemsGroupedByKind = groupBy (p: p.problem.kind) (
         mapAttrsToList (name: problem: {
           inherit name;
           inherit problem;
diff --git a/pkgs/test/problems/cases/broken-different-name/default.nix b/pkgs/test/problems/cases/broken-different-name/default.nix
new file mode 100644
index 000000000000..45921b997ecd
--- /dev/null
+++ b/pkgs/test/problems/cases/broken-different-name/default.nix
@@ -0,0 +1,17 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = { };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.description = "Some package";
+  meta.problems.someProblemName = {
+    kind = "broken";
+    message = "This package is broken because something.";
+  };
+}
diff --git a/pkgs/test/problems/cases/broken-different-name/expected-stderr b/pkgs/test/problems/cases/broken-different-name/expected-stderr
new file mode 100644
index 000000000000..0936f0436c45
--- /dev/null
+++ b/pkgs/test/problems/cases/broken-different-name/expected-stderr
@@ -0,0 +1,14 @@
+error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:12 because it has problems:
+- someProblemName (kind "broken"): This package is broken because something.
+
+See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
+To allow evaluation regardless, use:
+- Nixpkgs import: import nixpkgs { config = <below code>; }
+- NixOS: nixpkgs.config = <below code>;
+- nix-* commands: Put below code in ~/.config/nixpkgs/config.nix
+
+  {
+    problems.handlers = {
+      a.someProblemName = "warn"; # or "ignore"
+    };
+  }
