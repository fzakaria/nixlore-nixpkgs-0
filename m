From: "Else, Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] check-meta: allow `problems`, use in remediation
Date: Thu, 30 Oct 2025 05:05:26 +0000
Message-ID: <456908.patch.1528efebb0c4@nixpkgs.nixlore.dev>
In-Reply-To: <456908@nixpkgs.nixlore.dev>
References: <456908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456908/commits/1528efebb0c4cf14db5fd62514623196b6043b24
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waiting for a more comprehensive RFC 127 "Problems" implementation
(#177272), proactively packages to specify `meta.problems` and use
`problems` of kinds `unsupported` and `broken` to display context-aware
remediation messages.

This change is motivated by the merging of the CUDA13 PR, which included
denying in-tree support for using CUDA without enabling it Nixpkgs-wide.
Implementation-wise, unsupported packages were marked as `broken` (TBD:
make "unsupported"), and reasons are visible when `--trace-verbose`,
but obscured by the long and unhelpful NIXPKGS_ALLOW_BROKEN message.

Instead of reverting the CUDA13 changes, which are blocking for a number
of updates in the SciComp ecosystem, it seems better to allow
customization of remediation mesages.

In `cudaPackages` (and dependend `pythonXPackages`), we used to rely on
an ad hoc `brokenConditions` passthru attribute. Instead of moving that
to `meta`, rewrite them in the form compatible with the future RFC127
implementation.
---
 pkgs/stdenv/generic/check-meta.nix | 67 ++++++++++++++++++++++--------
 1 file changed, 49 insertions(+), 18 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index c59e92e114ea..c8c58cc99ec7 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -15,6 +15,7 @@ let
     concatMapStrings
     concatMapStringsSep
     concatStrings
+    concatStringsSep
     findFirst
     isDerivation
     length
@@ -197,10 +198,20 @@ let
   pos_str = meta: meta.position or "«unknown-file»";
 
   remediation = {
-    unfree = remediate_allowlist "Unfree" (remediate_predicate "allowUnfreePredicate");
-    non-source = remediate_allowlist "NonSource" (remediate_predicate "allowNonSourcePredicate");
-    broken = remediate_allowlist "Broken" (x: "");
-    unsupported = remediate_allowlist "UnsupportedSystem" (x: "");
+    unfree =
+      remediate_allowlist
+        #
+        "Unfree"
+        "insecure"
+        (remediate_predicate "allowUnfreePredicate");
+    non-source =
+      remediate_allowlist
+        #
+        "NonSource"
+        "non-source"
+        (remediate_predicate "allowNonSourcePredicate");
+    broken = remediate_allowlist "Broken" "broken" (x: "");
+    unsupported = remediate_allowlist "UnsupportedSystem" "unsupported" (x: "");
     blocklisted = x: "";
     insecure = remediate_insecure;
     broken-outputs = remediateOutputsToInstall;
@@ -240,20 +251,34 @@ let
          then pass `--impure` in order to allow use of environment variables.
     ";
 
-  remediate_allowlist = allow_attr: rebuild_amendment: attrs: ''
-    a) To temporarily allow ${remediation_phrase allow_attr}, you can use an environment variable
-       for a single invocation of the nix tools.
-
-         $ export ${remediation_env_var allow_attr}=1
-         ${flakeNote}
-    b) For `nixos-rebuild` you can set
-      { nixpkgs.config.allow${allow_attr} = true; }
-    in configuration.nix to override this.
-    ${rebuild_amendment attrs}
-    c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
-      { allow${allow_attr} = true; }
-    to ~/.config/nixpkgs/config.nix.
-  '';
+  remediate_allowlist =
+    allow_attr: reason_attr: rebuild_amendment: attrs:
+    let
+      reasons = builtins.concatMap (
+        { kind, message, ... }: optional (kind == reason_attr) message
+      ) attrs.meta.problems or [ ];
+      hasReasons = reasons != [ ];
+    in
+    optionalString hasReasons ''
+
+      Known problems:
+
+    ''
+    + concatStringsSep "\n" reasons
+    + optionalString (!hasReasons) ''
+      a) To temporarily allow ${remediation_phrase allow_attr}, you can use an environment variable
+         for a single invocation of the nix tools.
+
+           $ export ${remediation_env_var allow_attr}=1
+           ${flakeNote}
+      b) For `nixos-rebuild` you can set
+        { nixpkgs.config.allow${allow_attr} = true; }
+      in configuration.nix to override this.
+      ${rebuild_amendment attrs}
+      c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
+        { allow${allow_attr} = true; }
+      to ~/.config/nixpkgs/config.nix.
+    '';
 
   remediate_insecure =
     attrs:
@@ -362,6 +387,7 @@ let
         any
         listOf
         bool
+        submodule
         ;
       platforms = listOf (union [
         str
@@ -406,6 +432,11 @@ let
       unfree = bool;
       unsupported = bool;
       insecure = bool;
+
+      # For actual schema cf.
+      # https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md#package-problems
+      problems = listOf (attrsOf any);
+
       tests = {
         name = "test";
         verify =
