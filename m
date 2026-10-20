From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] buildPythonPackage: move enabledTest* assertions to meta.problems
Date: Tue, 20 Oct 2026 12:19:46 +0000
Message-ID: <576379.patch.3383efb57040@nixpkgs.nixlore.dev>
In-Reply-To: <576379@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379/commits/3383efb570405188e28b35ce739c71bbef0c2651
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And expand to cover finalAttrs.

Co-authored-by: Eman Resu <elevenaka11@gmail.com>
Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 .../python/mk-python-derivation.nix           | 57 ++++++++++++++-----
 1 file changed, 43 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index deb45885c378..d91c498154a5 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -35,6 +35,7 @@
 let
   inherit (builtins) unsafeGetAttrPos;
   inherit (lib)
+    concatMapStrings
     elem
     extendDerivation
     fixedWidthString
@@ -471,6 +472,47 @@ lib.extendMkDerivation {
                 + posString;
             };
 
+          # Any of enabledTest* is an empty list (internal)
+          ${
+            if
+              # `enabledTestPaths` is the most common,
+              # and then `enabledTests`,
+              # `enabledTestMarks` being the least common.
+              finalAttrs ? enabledTestPaths && finalAttrs.enabledTestPaths == [ ]
+              || finalAttrs ? enabledTests && finalAttrs.enabledTests == [ ]
+              || finalAttrs ? enabledTestMarks && finalAttrs.enabledTestMarks == [ ]
+            then
+              "buildPythonPackage-internal-enabledTests-empty"
+            else
+              null
+          } =
+            {
+              kind = "broken";
+              message = ''
+                ${finalAttrs.name}: Unexpected empty list found in enabledTest* attributes:
+              ''
+              +
+                # Cold path, use more compact expression.
+                concatMapStrings
+                  (
+                    n:
+                    let
+                      pos = if attrs.${n} or null != [ ] then unsafeGetAttrPos n attrs else null;
+                      posString = optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
+                    in
+                    optionalString (finalAttrs.${n} or null == [ ]) "- ${n}${posString}\n"
+                  )
+                  [
+                    "enabledTestMark"
+                    "enabledTestPath"
+                    "enabledTests"
+                  ]
+              + ''
+                Defining these attributes as empty lists is ambiguous.
+                To opt out from whitelisting, omit them, or set them as `null` when overriding.
+              '';
+            };
+
           # Deprecated pytestFlagsArray (internal)
           ${
             if
@@ -519,20 +561,7 @@ lib.extendMkDerivation {
       # If given use the specified checkPhase, otherwise use the setup hook.
       # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
       installCheckPhase = attrs.checkPhase;
-    }
-    //
-      lib.mapAttrs
-        (
-          name: value:
-          lib.throwIf (
-            attrs.${name} == [ ]
-          ) "${lib.getName finalAttrs}: ${name} must be unspecified, null or a non-empty list." attrs.${name}
-        )
-        {
-          ${if attrs ? enabledTestMarks then "enabledTestMarks" else null} = attrs.enabledTestMarks;
-          ${if attrs ? enabledTestPaths then "enabledTestPaths" else null} = attrs.enabledTestPaths;
-          ${if attrs ? enabledTests then "enabledTests" else null} = attrs.enabledTests;
-        };
+    };
 
   # This derivation transformation function must be independent to `attrs`
   # for fixed-point arguments support in the future.
