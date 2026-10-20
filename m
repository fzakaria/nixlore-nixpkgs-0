From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] buildPythonPackage: mark pytestFlagsArray deprecation with meta.problems
Date: Tue, 20 Oct 2026 12:19:44 +0000
Message-ID: <576379.patch.ae525ed194bc@nixpkgs.nixlore.dev>
In-Reply-To: <576379@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379/commits/ae525ed194bc37d40afb3991a2bc3ba1c1019b2c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark existing pytestFlagsArray in args with
`meta.problems.buildPythonPackage-deprecated-pytestFlagsArray`.

Drop the improvised `deprecatedFlagNotEmpty`.
---
 .../python/mk-python-derivation.nix           | 34 +++++++++++--------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index f14b9a70e693..3b3038781f9c 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -474,6 +474,26 @@ lib.extendMkDerivation {
                 + posString;
             };
 
+          # Deprecated pytestFlagsArray (internal)
+          ${
+            if attrs ? pytestFlagsArray && attrs.pytestFlagsArray != null && attrs.pytestFlagsArray != [ ] then
+              "buildPythonPackage-internal-pytestFlagsArray"
+            else
+              null
+          } =
+            {
+              kind = "broken";
+              message =
+                let
+                  pos = unsafeGetAttrPos "pytestFlagsArray" attrs;
+                  posString = optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
+                in
+                ''
+                  ${finalAttrs.name}: Deprecated argument pytestFlagsArray found${posString}
+                    Use pytestFlags or (enabled|disabled)(TestPaths|Tests|TestMarks) instead.
+                '';
+            };
+
           # Deprecated argument stdenv (internal)
           ${if attrs ? stdenv then "buildPythonPackage-internal-stdenv" else null} = {
             kind = "broken";
@@ -495,20 +515,6 @@ lib.extendMkDerivation {
       # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
       installCheckPhase = attrs.checkPhase;
     }
-    // (
-      let
-        deprecatedFlagNotEmpty =
-          attrs ? pytestFlagsArray && attrs.pytestFlagsArray != null && attrs.pytestFlagsArray != [ ];
-        pos = unsafeGetAttrPos "pytestFlagsArray" attrs;
-        posString = optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
-      in
-      {
-        ${if deprecatedFlagNotEmpty then "pytestFlagsArray" else null} = throw ''
-          buildPythonPackage: Deprecated flag pytestFlagsArray found${posString}
-            Use pytestFlags or (enabled|disabled)(TestPaths|Tests|TestMarks) instead.
-        '';
-      }
-    )
     //
       lib.mapAttrs
         (
