From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] python3Packages.mkPythonDerivation: warn if strictDeps or __structuredAttrs are redundantly set to true
Date: Fri, 18 Sep 2026 16:53:08 +0000
Message-ID: <564651.patch.ba375ac045c0@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/ba375ac045c066558dcfc9b68a8af70e74b17aca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still allows either to be 'false', which is no longer accepted in nixpkgs,
but should still be possible for out of tree users.
---
 .../interpreters/python/mk-python-derivation.nix   | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 87b7b31f657c..595e75f9dbec 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -33,7 +33,7 @@
 }:
 
 let
-  inherit (builtins) unsafeGetAttrPos;
+  inherit (builtins) unsafeGetAttrPos warn;
   inherit (lib)
     concatMapStrings
     elem
@@ -386,7 +386,17 @@ lib.extendMkDerivation {
           python
         ];
 
-      inherit __structuredAttrs strictDeps;
+      __structuredAttrs =
+        if attrs.__structuredAttrs or false then
+          warn "Explicitly setting `__structuredAttrs = true;` for Python package ${name} is redundant" __structuredAttrs
+        else
+          __structuredAttrs;
+
+      strictDeps =
+        if attrs.strictDeps or false then
+          warn "Explicitly setting `strictDeps = true;` for Python package ${name} is redundant" strictDeps
+        else
+          strictDeps;
 
       env = {
         LANG = "${if python.stdenv.hostPlatform.isDarwin then "en_US" else "C"}.UTF-8";
