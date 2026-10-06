From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] buildPythonPackage: warn against passthru.disabled and guard <pkg>.overrideAttrs when abortOnWarn
Date: Tue, 06 Oct 2026 08:16:35 +0000
Message-ID: <570803.patch.1e156fe15795@nixpkgs.nixlore.dev>
In-Reply-To: <570803@nixpkgs.nixlore.dev>
References: <570803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570803/commits/1e156fe15795cf51d6fe52b40fc5e75eb6f1a9b7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emit warning message upon accessing passthru.disabled

Throw against overriding passthru.disabled when NIX_ABORT_ON_WARN is on.
---
 .../python/mk-python-derivation.nix           | 47 ++++++++++++++++++-
 1 file changed, 45 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 4ab06c108481..a9a8c464bfda 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -33,7 +33,12 @@
 }:
 
 let
-  inherit (builtins) unsafeGetAttrPos;
+  inherit (builtins)
+    getEnv
+    trace
+    tryEval
+    unsafeGetAttrPos
+    ;
   inherit (lib)
     elem
     extendDerivation
@@ -53,6 +58,24 @@ let
     seq
     ;
 
+  # NOTE: We cannot catch the Nix option abort-on-warn here.
+  abortOnWarn = elem (getEnv "NIX_ABORT_ON_WARN") [
+    "1"
+    "true"
+    "yes"
+  ];
+
+  warnCatchably =
+    if abortOnWarn then
+      # `abort` fails `builtins.tryEval`, use `throw` instead.
+      throw
+    else
+      # Taken from lib.warn to avoid using builtins.warn
+      # as we cannot handle the Nix option abort-on-warn.
+      # NOTE: This function will stay `warn`
+      # even when the Nix option `abort-on-warn` is `true`.
+      msg: trace "[1;35mevaluation warning:[0m ${msg}";
+
   leftPadName =
     name: against:
     let
@@ -423,7 +446,9 @@ lib.extendMkDerivation {
           optional-dependencies
           ;
 
-        disabled = finalAttrs ? meta.problems.unsupportedPython;
+        disabled = warnCatchably ''
+          ${finalAttrs.name}: `passthru.disabled` is deprecated. Use `meta ? problems.unsupportedPython` instead.
+        '' (finalAttrs ? meta.problems.unsupportedPython);
 
         updateScript = nix-update-script { };
       }
@@ -469,6 +494,24 @@ lib.extendMkDerivation {
               + posString;
           };
 
+          # Deprecated attribute passthru.disabled
+          # Add only when environment variable NIX_ABORT_ON_WARN is set.
+          ${
+            if
+              abortOnWarn && finalAttrs ? passthru.disabled && (tryEval finalAttrs.passthru.disabled).success
+            then
+              "buildPythonPackage-internal-disabled-overrideAttrs"
+            else
+              null
+          } =
+            {
+              kind = "broken";
+              message = ''
+                buildPythonPackage: ${finalAttrs.name}: Overriding attribute `passthru.disabled` with `<pkg>.overrideAttrs` is deprecated.
+                  Add/remove `meta.problems.unsupportedPython` instead.
+              '';
+            };
+
           # Deprecated argument stdenv (internal)
           ${if attrs ? stdenv then "buildPythonPackage-internal-stdenv" else null} = {
             kind = "broken";
