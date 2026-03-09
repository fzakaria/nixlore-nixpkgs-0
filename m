From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] stdenv: micro-optimize overrideAttrs to compensate
Date: Mon, 09 Mar 2026 20:38:11 +0000
Message-ID: <498346.patch.e48b2b9a274e@nixpkgs.nixlore.dev>
In-Reply-To: <498346@nixpkgs.nixlore.dev>
References: <498346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498346/commits/e48b2b9a274e8b39049183e0d35e6cb163c5337f
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 55 +++++++++++++++----------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 5177b2245f1b..82ce2108ca2e 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -88,29 +88,30 @@ let
       # NOTE: the above documentation had to be duplicated in `lib/customisation.nix`: `makeOverridable`.
       overrideAttrs =
         f0:
-        let
-          extends' =
-            overlay: f:
+        makeDerivationExtensible (
+          final:
+          let
+            prev = rattrs final;
+            thisOverlay = lib.toExtension f0 final prev;
+            warnForBadVersionOverride = (
+              thisOverlay ? version
+              && prev ? src
+              && prev ? version
+              # We could check that the version is actually distinct, but that
+              # would probably just delay the inevitable, or preserve tech debt.
+              # && prev.version != thisOverlay.version
+              && !(thisOverlay ? src)
+              && !(thisOverlay.__intentionallyOverridingVersion or false)
+            );
+          in
+          lib.warnIf warnForBadVersionOverride
             (
-              final:
               let
-                prev = f final;
-                thisOverlay = overlay final prev;
-                warnForBadVersionOverride = (
-                  prev ? src
-                  && thisOverlay ? version
-                  && prev ? version
-                  # We could check that the version is actually distinct, but that
-                  # would probably just delay the inevitable, or preserve tech debt.
-                  # && prev.version != thisOverlay.version
-                  && !(thisOverlay ? src)
-                  && !(thisOverlay.__intentionallyOverridingVersion or false)
-                );
                 pname = args.pname or "<unknown name>";
                 version = args.version or "<unknown version>";
                 pos = builtins.unsafeGetAttrPos "version" thisOverlay;
               in
-              lib.warnIf warnForBadVersionOverride ''
+              ''
                 ${
                   args.name or "${pname}-${version}"
                 } was overridden with `version` but not `src` at ${pos.file or "<unknown file>"}:${
@@ -129,10 +130,22 @@ let
                 })
 
                 (To silence this warning, set `__intentionallyOverridingVersion = true` in your `overrideAttrs` call.)
-              '' (prev // (removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
-            );
-        in
-        makeDerivationExtensible (extends' (lib.toExtension f0) rattrs);
+              ''
+            )
+            (
+              prev
+              // (
+                # The `if` is logically redundant with the `removeAttrs`, but
+                # this way is faster according to Nix stats, and this is a
+                # hotter path now that every pkgs/by-name package calls
+                # `overrideAttrs`.
+                if thisOverlay ? __intentionallyOverridingVersion then
+                  removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]
+                else
+                  thisOverlay
+              )
+            )
+        );
 
       finalPackage = mkDerivationSimple overrideAttrs args;
 
