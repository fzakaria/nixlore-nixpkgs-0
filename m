From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] WIP: meta.problems: migrate unsupported platform warnings
Date: Fri, 24 Jul 2026 13:02:19 +0000
Message-ID: <545234.patch.5794d7582be7@nixpkgs.nixlore.dev>
In-Reply-To: <545234@nixpkgs.nixlore.dev>
References: <545234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545234/commits/5794d7582be7b23a7a65de5c2cf2e79b2a15ddfa
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces the unsupported meta attribute from the legacy code to
the new meta.problems. For backwards compatibility the environment
variables and nixpkgs.config attributes work as they used to.
Additionally we can now use the matcher infrastructure to enforce the
platform checks.

TODO: add the `unsupported` type to the default configuration so it
fails eval.
---
 pkgs/stdenv/generic/check-meta.nix | 61 +++-------------------------
 pkgs/stdenv/generic/problems.nix   | 64 ++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+), 55 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index c14b82654ec6..211d7eadf2da 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -32,14 +32,9 @@ let
     ;
 
   inherit (lib.meta)
-    platformMatch
     cpeFullVersionWithVendor
     ;
 
-  inherit (lib.generators)
-    toPretty
-    ;
-
   inherit (builtins)
     getEnv
     ;
@@ -50,12 +45,11 @@ let
     completeMetaProblems
     ;
 
-
-    inherit (import ./remediation.nix { inherit lib; })
-      remediateOutputsToInstall
-      remediate_allowlist
-      remediate_predicate
-      remediate_insecure
+  inherit (import ./remediation.nix { inherit lib; })
+    remediateOutputsToInstall
+    remediate_allowlist
+    remediate_predicate
+    remediate_insecure
     ;
 
   checkProblems = genCheckProblems config;
@@ -105,9 +99,6 @@ let
 
   hasBlocklistedLicense = hasListedLicense blocklist;
 
-  allowUnsupportedSystem =
-    config.allowUnsupportedSystem || getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1";
-
   isUnfree =
     licenses:
     if isAttrs licenses && licenses ? "licenseType" then
@@ -127,20 +118,6 @@ let
 
   isMarkedBroken = attrs: attrs.meta.broken or false;
 
-  # Logical inversion of meta.availableOn for hostPlatform
-  hasUnsupportedPlatform =
-    hostPlatform:
-    let
-      inherit (hostPlatform) system;
-      # in almost all cases, meta.platforms is a simple list of strings, and we
-      # can just check if it contains the current system. we only run the more
-      # intensive platformMatch if necessary
-      anyHostPlatform = list: elem system list || any (platformMatch hostPlatform) list;
-    in
-    pkg:
-    pkg ? meta.platforms && !(anyHostPlatform pkg.meta.platforms)
-    || pkg ? meta.badPlatforms && anyHostPlatform pkg.meta.badPlatforms;
-
   isMarkedInsecure = attrs: (attrs.meta.knownVulnerabilities or [ ]) != [ ];
 
   # Allow granular checks to allow only some unfree packages
@@ -204,7 +181,6 @@ let
 
   pos_str = meta: meta.position or "«unknown-file»";
 
-
   metaType =
     let
       types = import ../../../lib/meta-types.nix { inherit lib; };
@@ -305,11 +281,7 @@ let
   # !!! reason strings are hardcoded into OfBorg, make sure to keep them in sync
   # Along with a boolean flag for each reason
   checkValidity =
-    hostPlatform:
-    let
-      hasUnsupportedPlatform' = hasUnsupportedPlatform hostPlatform;
-    in
-    attrs:
+    hostPlatform: attrs:
     if !attrs ? meta then
       null
     else
@@ -351,23 +323,6 @@ let
         msg = "contains elements not built from source (‘${showSourceType attrs.meta.sourceProvenance}’)";
         remediation = remediate_allowlist "NonSource" (remediate_predicate "allowNonSourcePredicate" attrs);
       }
-    else if hasUnsupportedPlatform' attrs && !allowUnsupportedSystem then
-      let
-        toPretty' = toPretty {
-          allowPrettyValues = true;
-          indent = "  ";
-        };
-      in
-      {
-        reason = "unsupported";
-        msg = ''
-          is not available on the requested hostPlatform:
-            hostPlatform.system = "${hostPlatform.system}"
-            package.meta.platforms = ${toPretty' (attrs.meta.platforms or [ ])}
-            package.meta.badPlatforms = ${toPretty' (attrs.meta.badPlatforms or [ ])}
-        '';
-        remediation = remediate_allowlist "UnsupportedSystem" "";
-      }
     else if hasDisallowedInsecure attrs then
       {
         reason = "insecure";
@@ -415,9 +370,6 @@ let
   #   validity = checkMeta.assertValidity hostPlatform { inherit meta attrs; };
   commonMeta =
     hostPlatform:
-    let
-      hasUnsupportedPlatform' = hasUnsupportedPlatform hostPlatform;
-    in
     {
       validity,
       attrs,
@@ -556,7 +508,6 @@ let
       # Expose the result of the checks for everyone to see.
       unfree = hasUnfreeLicense attrs;
       broken = isMarkedBroken attrs;
-      unsupported = hasUnsupportedPlatform' attrs;
       insecure = isMarkedInsecure attrs;
 
       problems = completeMetaProblems config hostPlatform attrs;
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 3beac52841fd..30a952cdf369 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -52,6 +52,10 @@ rec {
     unique
     ;
 
+  inherit (lib.generators)
+    toPretty
+    ;
+
   inherit (lib.meta)
     platformMatch
     ;
@@ -134,6 +138,65 @@ rec {
         };
       };
     };
+    unsupported = {
+      manualAllowed = true;
+      isUnique = true;
+      nixpkgsInternalUseAllowed = true;
+      automatic =
+        let
+          envAllowUnsupportedSystem = getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1";
+          # Logical inversion of meta.availableOn for hostPlatform
+          hasUnsupportedPlatform =
+            hostPlatform:
+            let
+              inherit (hostPlatform) system;
+              # in almost all cases, meta.platforms is a simple list of strings, and we
+              # can just check if it contains the current system. we only run the more
+              # intensive platformMatch if necessary
+              anyHostPlatform = list: elem system list || any (platformMatch hostPlatform) list;
+            in
+            pkg:
+            pkg ? meta.platforms && !(anyHostPlatform pkg.meta.platforms)
+            || pkg ? meta.badPlatforms && anyHostPlatform pkg.meta.badPlatforms;
+        in
+        {
+          condition =
+            config:
+            let
+              allowUnsupportedSystem = config.allowUnsupportedSystem || envAllowUnsupportedSystem;
+            in
+            hostPlatform:
+            let
+              hasUnsupportedPlatform' = hasUnsupportedPlatform hostPlatform;
+            in
+            attrs: hasUnsupportedPlatform' attrs && !allowUnsupportedSystem;
+          value =
+            let
+              # lazily importing the library only when we need it for
+              # the actual message value. The import will be cached
+              # anyway and the thunk will only exist once unless there
+              # are multiple lines importing it.
+              inherit (import ./remediations.nix { inherit lib; }) remediate_allowlist;
+            in
+            _config: hostPlatform: attrs: {
+              message =
+                let
+                  toPretty' = toPretty {
+                    allowPrettyValues = true;
+                    indent = "  ";
+                  };
+                in
+                ''
+                  is not available on the requested hostPlatform:
+                    hostPlatform.system = "${hostPlatform.system}"
+                    package.meta.platforms = ${toPretty' (attrs.meta.platforms or [ ])}
+                    package.meta.badPlatforms = ${toPretty' (attrs.meta.badPlatforms or [ ])}
+                '';
+              # FIXME: add remediation support to meta.problems
+              remediation = remediate_allowlist "UnsupportedSystem" "";
+            };
+        };
+    };
     removal = {
       manualAllowed = true;
       isUnique = true;
@@ -580,6 +643,7 @@ rec {
               ${concatMapStringsSep "\n" (x: "- ${fullMessage x}") errorProblems}
             '';
             ## TODO: Add mention of problem.matchers, or maybe better link to docs of that
+            ## TODO: add remediation
             remediation = ''
               See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
               To allow evaluation regardless, use:
