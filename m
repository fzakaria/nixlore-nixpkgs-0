From: "Alexander Bantyev" <balsoft@balsoft.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv.mkDerivation: add attributePositionInformation
Date: Wed, 20 May 2026 14:41:36 +0000
Message-ID: <522257.patch.60e7043a9a00@nixpkgs.nixlore.dev>
In-Reply-To: <522257@nixpkgs.nixlore.dev>
References: <522257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522257/commits/60e7043a9a0032db19e6af903f989b10d920dd62
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a new attribute, attributePositionInformation, to all derivation
attributes produced by mkDerivation.

This attribute contains structured information about set positions of
all attributes passed as an argument to mkDerivation.

This is useful because mkDerivation modifies or simply inherits some
attributes from its argument, thus breaking builtins.unsafeGetAttrPos.
---
 doc/redirects.json                      |  3 +++
 doc/release-notes/rl-2611.section.md    |  3 +++
 doc/stdenv/stdenv.chapter.md            | 15 +++++++++++++++
 pkgs/stdenv/generic/make-derivation.nix | 17 +++++++++++++++++
 4 files changed, 38 insertions(+)

diff --git a/doc/redirects.json b/doc/redirects.json
index 21e7d9a68d31..1eab1d27e405 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -406,6 +406,9 @@
   "sec-allow-insecure": [
     "index.html#sec-allow-insecure"
   ],
+  "sec-attribute-position-information": [
+    "index.html#sec-attribute-position-information"
+  ],
   "sec-build-helper-extendMkDerivation": [
     "index.html#sec-build-helper-extendMkDerivation"
   ],
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 5e674df1f8da..e55710e6a0f0 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -45,6 +45,9 @@
   Package-URLs allow reliably identifying and locating software packages.
   Maintainers of derivations using the adapted fetchers should rely on the `drv.src.meta.identifiers.v1.purl` default identifier and can enhance their `drv.meta.identifiers.v1.purls` list once they would like to have additional identifiers.
   Maintainers using `fetchurl` for `drv.src` are urged to adapt their `drv.meta.identifiers.purlParts` for proper identification.
+- `mkDerivation` now adds an `attributePositionInformation` attribute to
+  all derivations it procudes, providing a way for downstream tooling to obtain
+  derivation position information.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-26.11-lib}
 
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index afcc6cf807c1..b5cba23ffd80 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -588,6 +588,21 @@ Unlike the `pkg` binding in the above example, the `finalAttrs` parameter always
 
 See also the section about [`passthru.tests`](#var-passthru-tests).
 
+### Attribute position information {#sec-attribute-position-information}
+
+Since `mkDerivation` modifies various attributes passed to it, a naive `builtins.unsafeGetAttrPos` call on any of its output attributes would be useless.
+As such, an `attributePositionInformation` attribute is passed along with the derivation attrs, containing information about original locations of attributes.
+This is intended for CI and tooling like [nixpkgs-vet](https://github.com/nixos/nixpkgs-vet).
+
+The structure of the attribute mirrors the structure of `mkDerivation` arguments, except each argument becomes and attrset containing a `__pos` argument, the format of which matches the output of `builtins.unsafeGetAttrPos`.
+Arguments which were originally attrsets (e.g. `meta`, `passthru`) are recursed into according to the algorithm above.
+
+For example:
+
+* `package.attributePositionInformation.patches.__pos` contains the position where the `patches` were originally defined
+* `package.attributePositionInformation.meta.__pos` contains the position where the `meta` was originally defined
+* `package.attributePositionInformation.meta.maintainers.__pos` contains the position where `meta.maintianers` was originally defined.
+
 ## Phases {#sec-stdenv-phases}
 
 `stdenv.mkDerivation` sets the Nix [derivation](https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations)'s builder to a script that loads the stdenv `setup.sh` bash library and calls `genericBuild`. Most packaging functions rely on this default builder.
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89d413931c1b..16444075f896 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -37,6 +37,7 @@ let
     mapAttrs
     mapNullable
     optional
+    optionalAttrs
     optionalString
     optionals
     remove
@@ -1062,6 +1063,22 @@ let
 
         inherit passthru overrideAttrs;
         inherit meta;
+
+        # Pass through attribute position information for our input attrs.
+        # The reason this is here and not in meta is to avoid polluting `nix-env --meta` even more.
+        attributePositionInformation =
+          let
+            process =
+              a:
+              mapAttrs (
+                name: value:
+                {
+                  __pos = builtins.unsafeGetAttrPos name a;
+                }
+                // optionalAttrs (isAttrs value) (value.attributePositionInformation or (process value))
+              ) a;
+          in
+          attrs.attributePositionInformation or (process attrs);
       }
       //
         # Pass through extra attributes that are not inputs, but
