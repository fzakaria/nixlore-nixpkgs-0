From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] stdenv.mkDerivation: validate `name`, `pname` and `version`
Date: Tue, 11 Aug 2026 14:15:52 +0000
Message-ID: <551506.patch.a870da5ade4a@nixpkgs.nixlore.dev>
In-Reply-To: <551506@nixpkgs.nixlore.dev>
References: <551506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551506/commits/a870da5ade4ad86dfbd3c3becc7d6c8a76e320de
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two ways of getting the name wrong both failed late and unhelpfully.

`name` was defined through a conditional attribute name, so a derivation
with neither `name` nor a `pname`/`version` pair simply did not get one.
Nix's `derivation` requires `name` unconditionally, so this never
silently succeeded -- it failed one layer down, inside derivationStrict,
with no indication of which package or which attribute was at fault:

    error: attribute 'name' missing

A malformed `version` failed just as late. The old assertion rejected
only null, so a number passed it and died on the next line, at the
`"${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"`
interpolation:

    error: cannot coerce an integer to a string: 0

So define `name` unconditionally and state the whole requirement in one
assertion, placed immediately before the interpolation it protects:

    mkDerivation { }
    => error: mkDerivation requires either a `name` attribute, or a
       `pname` and a `version`, both strings.
       Got `pname` = null and `version` = null.

    mkDerivation { pname = "demo"; version = 0; }
    => ... Got `pname` = "demo" and `version` = 0.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/stdenv/generic/make-derivation.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8136bc76c16d..9003ba67a1aa 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -648,7 +648,7 @@ let
         ];
 
         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
-          ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
+          name =
             let
               # Indicate the host platform of the derivation if cross compiling.
               # Fixed-output derivations like source tarballs shouldn't get a host
@@ -687,9 +687,14 @@ let
               if attrs ? name then
                 attrs.name + hostSuffix
               else
-                # we cannot coerce null to a string below
                 assert
-                  (attrs ? version && attrs.version != null) || throw "The `version` attribute cannot be null.";
+                  isString (attrs.pname or null) && isString (attrs.version or null)
+                  || throw ''
+                    mkDerivation requires either a `name` attribute, or a `pname` and a `version`, both strings.
+                    Got `pname` = ${toPretty { multiline = false; } (attrs.pname or null)} and `version` = ${
+                      toPretty { multiline = false; } (attrs.version or null)
+                    }.
+                  '';
                 "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"
             );
 
