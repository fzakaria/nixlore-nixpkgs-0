From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv/meta/problems: add an `unsupported` manual problem kind
Date: Fri, 19 Jun 2026 04:29:35 +0000
Message-ID: <533181.patch.95b27df2a5cb@nixpkgs.nixlore.dev>
In-Reply-To: <533181@nixpkgs.nixlore.dev>
References: <533181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533181/commits/95b27df2a5cbdb91abc6d827709a90c11e4529d1
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `unsupported` to the set of problem kinds that may be specified in
`meta.problems`, defaulting to an error that is bypassed by
`allowUnsupportedSystem` (mirroring how `broken` is bypassed by
`allowBroken`). This is purely additive: the legacy
`meta.platforms`/`meta.badPlatforms` platform check in check-meta.nix is
left untouched, so the two unsupported mechanisms coexist.

Adds problems test cases covering the new kind: error-by-default
(unsupported-manual), and the two bypass paths (allow-unsupported via
config, allow-unsupported-env via NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM).

Assisted-by: Claude Opus 4.8 (1M context) <noreply@anthropic.com>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/stdenv/generic/problems.nix              |  9 +++++++++
 .../cases/allow-unsupported-env/default.nix   | 18 +++++++++++++++++
 .../cases/allow-unsupported-env/env.nix       |  3 +++
 .../allow-unsupported-env/expected-stderr     |  1 +
 .../cases/allow-unsupported/default.nix       | 20 +++++++++++++++++++
 .../cases/allow-unsupported/expected-stderr   |  1 +
 .../cases/invalid-kind-error/expected-stderr  |  2 +-
 .../cases/unsupported-manual/default.nix      | 17 ++++++++++++++++
 .../cases/unsupported-manual/expected-stderr  | 14 +++++++++++++
 pkgs/top-level/config.nix                     | 10 ++++++++++
 10 files changed, 94 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/test/problems/cases/allow-unsupported-env/default.nix
 create mode 100644 pkgs/test/problems/cases/allow-unsupported-env/env.nix
 create mode 100644 pkgs/test/problems/cases/allow-unsupported-env/expected-stderr
 create mode 100644 pkgs/test/problems/cases/allow-unsupported/default.nix
 create mode 100644 pkgs/test/problems/cases/allow-unsupported/expected-stderr
 create mode 100644 pkgs/test/problems/cases/unsupported-manual/default.nix
 create mode 100644 pkgs/test/problems/cases/unsupported-manual/expected-stderr

diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index ae2ef4a59e22..db2bd63044d4 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -133,6 +133,15 @@ rec {
       nixpkgsInternalUseAllowed = false;
       automatic = null;
     };
+    # A package that is legitimately not applicable to the current configuration (as opposed to
+    # `broken`, which signals that the package currently fails to build or work). Defaults to an error
+    # that is bypassed by `allowUnsupportedSystem`, via the default matcher in ../../top-level/config.nix.
+    unsupported = {
+      manualAllowed = true;
+      isUnique = false;
+      nixpkgsInternalUseAllowed = true;
+      automatic = null;
+    };
   };
 
   # Problem kinds that are currently allowed to be specified in `meta.problems`
diff --git a/pkgs/test/problems/cases/allow-unsupported-env/default.nix b/pkgs/test/problems/cases/allow-unsupported-env/default.nix
new file mode 100644
index 000000000000..221df4c5e476
--- /dev/null
+++ b/pkgs/test/problems/cases/allow-unsupported-env/default.nix
@@ -0,0 +1,18 @@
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
+  meta.maintainers = [ "hello" ];
+  meta.description = "Some package";
+  meta.problems.platformSpecific = {
+    kind = "unsupported";
+    message = "This package is not supported on the current platform.";
+  };
+}
diff --git a/pkgs/test/problems/cases/allow-unsupported-env/env.nix b/pkgs/test/problems/cases/allow-unsupported-env/env.nix
new file mode 100644
index 000000000000..9c20ff4263ca
--- /dev/null
+++ b/pkgs/test/problems/cases/allow-unsupported-env/env.nix
@@ -0,0 +1,3 @@
+{
+  NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM = 1;
+}
diff --git a/pkgs/test/problems/cases/allow-unsupported-env/expected-stderr b/pkgs/test/problems/cases/allow-unsupported-env/expected-stderr
new file mode 100644
index 000000000000..c255c1d5a32b
--- /dev/null
+++ b/pkgs/test/problems/cases/allow-unsupported-env/expected-stderr
@@ -0,0 +1 @@
+warning: you did not specify '--add-root'; the result might be removed by the garbage collector
diff --git a/pkgs/test/problems/cases/allow-unsupported/default.nix b/pkgs/test/problems/cases/allow-unsupported/default.nix
new file mode 100644
index 000000000000..c9e90d58cf6d
--- /dev/null
+++ b/pkgs/test/problems/cases/allow-unsupported/default.nix
@@ -0,0 +1,20 @@
+{ nixpkgs }:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      allowUnsupportedSystem = true;
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.maintainers = [ "hello" ];
+  meta.description = "Some package";
+  meta.problems.platformSpecific = {
+    kind = "unsupported";
+    message = "This package is not supported on the current platform.";
+  };
+}
diff --git a/pkgs/test/problems/cases/allow-unsupported/expected-stderr b/pkgs/test/problems/cases/allow-unsupported/expected-stderr
new file mode 100644
index 000000000000..c255c1d5a32b
--- /dev/null
+++ b/pkgs/test/problems/cases/allow-unsupported/expected-stderr
@@ -0,0 +1 @@
+warning: you did not specify '--add-root'; the result might be removed by the garbage collector
diff --git a/pkgs/test/problems/cases/invalid-kind-error/expected-stderr b/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
index ebe1432f027a..f6c082576a21 100644
--- a/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
+++ b/pkgs/test/problems/cases/invalid-kind-error/expected-stderr
@@ -1,2 +1,2 @@
 error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:11 because it has an invalid meta attrset:
-  - a.meta.problems.invalid: Problem kind invalid, inferred from the problem name, is invalid; expected enum<broken,deprecated,maintainerless,removal>. You can specify an explicit problem kind with `a.meta.problems.invalid.kind`
+  - a.meta.problems.invalid: Problem kind invalid, inferred from the problem name, is invalid; expected enum<broken,deprecated,maintainerless,removal,unsupported>. You can specify an explicit problem kind with `a.meta.problems.invalid.kind`
diff --git a/pkgs/test/problems/cases/unsupported-manual/default.nix b/pkgs/test/problems/cases/unsupported-manual/default.nix
new file mode 100644
index 000000000000..1a972887c931
--- /dev/null
+++ b/pkgs/test/problems/cases/unsupported-manual/default.nix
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
+  meta.problems.platformSpecific = {
+    kind = "unsupported";
+    message = "This package is not supported on the current platform.";
+  };
+}
diff --git a/pkgs/test/problems/cases/unsupported-manual/expected-stderr b/pkgs/test/problems/cases/unsupported-manual/expected-stderr
new file mode 100644
index 000000000000..09dac39e1141
--- /dev/null
+++ b/pkgs/test/problems/cases/unsupported-manual/expected-stderr
@@ -0,0 +1,14 @@
+error: Refusing to evaluate package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:12 because it has problems:
+- platformSpecific (kind "unsupported"): This package is not supported on the current platform.
+
+See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
+To allow evaluation regardless, use:
+- Nixpkgs import: import nixpkgs { config = <below code>; }
+- NixOS: nixpkgs.config = <below code>;
+- nix-* commands: Put below code in ~/.config/nixpkgs/config.nix
+
+  {
+    problems.handlers = {
+      a.platformSpecific = "warn"; # or "ignore"
+    };
+  }
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4fc6dea92528..aec396d6133b 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -554,6 +554,16 @@ in
         kind = "broken";
         handler = "error";
       }
+      # A package with an `unsupported`-kind problem is an error unless the user opts in to
+      # unsupported systems, in which case the matcher disappears and the handler falls back to
+      # the default "ignore". This is the single bypass point for `kind = "unsupported"` problems.
+      (lib.mkIf
+        (!(config.allowUnsupportedSystem || builtins.getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1"))
+        {
+          kind = "unsupported";
+          handler = "error";
+        }
+      )
       # Be loud and clear about package removals
       {
         kind = "removal";
