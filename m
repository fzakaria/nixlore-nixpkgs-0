From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] buildPythonPackages: extend pytestFlagsArray deprecation error to overrideAttrs
Date: Tue, 20 Oct 2026 12:19:45 +0000
Message-ID: <576379.patch.91c11834a8a6@nixpkgs.nixlore.dev>
In-Reply-To: <576379@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379/commits/91c11834a8a6e24a91d2b0406952ce17bbb42db7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the help of `meta.problems`.

Add position only when pytestFlagsArray are also non-empty
in buildPythonPackage/overridePythonAttrs arguments.
---
 .../interpreters/python/mk-python-derivation.nix  | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 3b3038781f9c..deb45885c378 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -121,9 +121,6 @@ lib.extendMkDerivation {
     "dependencies"
     "optional-dependencies"
     "build-system"
-
-    # Deprecated arguments
-    "pytestFlagsArray"
   ];
 
   extendDrvArgs =
@@ -476,7 +473,11 @@ lib.extendMkDerivation {
 
           # Deprecated pytestFlagsArray (internal)
           ${
-            if attrs ? pytestFlagsArray && attrs.pytestFlagsArray != null && attrs.pytestFlagsArray != [ ] then
+            if
+              finalAttrs ? pytestFlagsArray
+              && finalAttrs.pytestFlagsArray != null
+              && finalAttrs.pytestFlagsArray != [ ]
+            then
               "buildPythonPackage-internal-pytestFlagsArray"
             else
               null
@@ -485,7 +486,11 @@ lib.extendMkDerivation {
               kind = "broken";
               message =
                 let
-                  pos = unsafeGetAttrPos "pytestFlagsArray" attrs;
+                  pos =
+                    if attrs ? pytestFlagsArray && attrs.pytestFlagsArray != null && attrs.pytestFlagsArray != [ ] then
+                      unsafeGetAttrPos "pytestFlagsArray" attrs
+                    else
+                      null;
                   posString = optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
                 in
                 ''
