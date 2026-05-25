From: "caverav" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/check-meta: route warnings through handleEvalIssue
Date: Mon, 25 May 2026 05:43:37 +0000
Message-ID: <523892.patch.1a5c5140787f@nixpkgs.nixlore.dev>
In-Reply-To: <523892@nixpkgs.nixlore.dev>
References: <523892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523892/commits/1a5c5140787f5f0a055bd470b180528ed738ac3b
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix            |  5 ++++-
 pkgs/stdenv/generic/problems.nix              |  1 +
 .../cases/handleEvalIssue-warning/default.nix | 19 +++++++++++++++++++
 .../handleEvalIssue-warning/expected-stderr   |  2 ++
 4 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/test/problems/cases/handleEvalIssue-warning/default.nix
 create mode 100644 pkgs/test/problems/cases/handleEvalIssue-warning/expected-stderr

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 91e40c365127..6075014e8e24 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -675,7 +675,10 @@ let
             "Package '${getNameWithVersion attrs}' in ${pos_str meta} ${warning.msg}"
             + lib.optionalString (!inHydra && warning.remediation != "") " ${warning.remediation}";
         in
-        warn msg acc;
+        if config ? handleEvalIssue then
+          builtins.seq (config.handleEvalIssue warning.kind msg) acc
+        else
+          warn msg acc;
     in
     # Give all warnings first, then error if any
     builtins.seq (foldl' giveWarning null warnings) withError;
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 926075bd8229..9a4c91a818e0 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -500,6 +500,7 @@ rec {
 
       warnings = map (x: {
         reason = "problem";
+        inherit (x) kind;
         msg = "has the following problem: ${fullMessage x}";
         remediation = "See https://nixos.org/manual/nixpkgs/unstable#sec-problems"; # TODO: Add remediation, maybe just link to docs to keep it small
       }) warnProblems;
diff --git a/pkgs/test/problems/cases/handleEvalIssue-warning/default.nix b/pkgs/test/problems/cases/handleEvalIssue-warning/default.nix
new file mode 100644
index 000000000000..5161b398f330
--- /dev/null
+++ b/pkgs/test/problems/cases/handleEvalIssue-warning/default.nix
@@ -0,0 +1,19 @@
+{
+  nixpkgs ? ../../../../..,
+}:
+let
+  pkgs = import nixpkgs {
+    system = "x86_64-linux";
+    overlays = [ ];
+    config = {
+      checkMeta = true;
+      handleEvalIssue = reason: msg: builtins.trace "reason: ${reason}, msg: ${msg}" true;
+    };
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "a";
+  version = "0";
+  meta.description = "Some package";
+  meta.problems.removal.message = "To be removed.";
+}
diff --git a/pkgs/test/problems/cases/handleEvalIssue-warning/expected-stderr b/pkgs/test/problems/cases/handleEvalIssue-warning/expected-stderr
new file mode 100644
index 000000000000..4a401072b469
--- /dev/null
+++ b/pkgs/test/problems/cases/handleEvalIssue-warning/expected-stderr
@@ -0,0 +1,2 @@
+trace: reason: removal, msg: Package 'a-0' in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:17 has the following problem: removal: To be removed. See https://nixos.org/manual/nixpkgs/unstable#sec-problems
+warning: you did not specify '--add-root'; the result might be removed by the garbage collector
