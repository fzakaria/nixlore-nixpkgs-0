From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] stdenv.mkDerivation: inline several `let` variables
Date: Sun, 26 Apr 2026 16:15:49 +0000
Message-ID: <513729.patch.59264b680a90@nixpkgs.nixlore.dev>
In-Reply-To: <513729@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729/commits/59264b680a908ffed6af2969be39cda94b6dbb28
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 55 ++++++++++++-------------
 1 file changed, 27 insertions(+), 28 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index ab7dce917a6f..bcb8caf0f982 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -95,31 +95,28 @@ let
       # NOTE: the above documentation had to be duplicated in `lib/customisation.nix`: `makeOverridable`.
       overrideAttrs =
         f0:
-        let
-          extends' =
-            overlay: f:
-            (
-              final:
-              let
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
-                pname = args.pname or "<unknown name>";
-                version = args.version or "<unknown version>";
-                pos = builtins.unsafeGetAttrPos "version" thisOverlay;
-              in
-              lib.warnIf warnForBadVersionOverride ''
+        makeDerivationExtensible (
+          (
+            overlay: f: final:
+            let
+              prev = f final;
+              thisOverlay = overlay final prev;
+              pos = builtins.unsafeGetAttrPos "version" thisOverlay;
+            in
+            lib.warnIf
+              (
+                prev ? src
+                && thisOverlay ? version
+                && prev ? version
+                # We could check that the version is actually distinct, but that
+                # would probably just delay the inevitable, or preserve tech debt.
+                # && prev.version != thisOverlay.version
+                && !(thisOverlay ? src)
+                && !(thisOverlay.__intentionallyOverridingVersion or false)
+              )
+              ''
                 ${
-                  args.name or "${pname}-${version}"
+                  args.name or "${args.pname or "<unknown name>"}-${args.version or "<unknown version>"}"
                 } was overridden with `version` but not `src` at ${pos.file or "<unknown file>"}:${
                   toString pos.line or "<unknown line>"
                 }:${toString pos.column or "<unknown column>"}.
@@ -136,10 +133,12 @@ let
                 })
 
                 (To silence this warning, set `__intentionallyOverridingVersion = true` in your `overrideAttrs` call.)
-              '' (prev // (removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
-            );
-        in
-        makeDerivationExtensible (extends' (lib.toExtension f0) rattrs);
+              ''
+              (prev // (removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
+          )
+            (lib.toExtension f0)
+            rattrs
+        );
 
       finalPackage = mkDerivationSimple overrideAttrs args;
 
