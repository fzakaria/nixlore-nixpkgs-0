From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] stdenv.mkDerivation: inline function calls
Date: Sun, 26 Apr 2026 16:16:00 +0000
Message-ID: <513729.patch.5e347175022b@nixpkgs.nixlore.dev>
In-Reply-To: <513729@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729/commits/5e347175022ba2da7f7b4dfb436ba55a3ac798b2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 80 ++++++++++++-------------
 1 file changed, 38 insertions(+), 42 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 2a8361efe328..4bb75a46fbf2 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -96,48 +96,44 @@ let
       overrideAttrs =
         f0:
         makeDerivationExtensible (
-          (
-            overlay: f: final:
-            let
-              prev = f final;
-              thisOverlay = overlay final prev;
-              pos = builtins.unsafeGetAttrPos "version" thisOverlay;
-            in
-            lib.warnIf
-              (
-                prev ? src
-                && thisOverlay ? version
-                && prev ? version
-                # We could check that the version is actually distinct, but that
-                # would probably just delay the inevitable, or preserve tech debt.
-                # && prev.version != thisOverlay.version
-                && !(thisOverlay ? src)
-                && !(thisOverlay.__intentionallyOverridingVersion or false)
-              )
-              ''
-                ${
-                  args.name or "${args.pname or "<unknown name>"}-${args.version or "<unknown version>"}"
-                } was overridden with `version` but not `src` at ${pos.file or "<unknown file>"}:${
-                  toString pos.line or "<unknown line>"
-                }:${toString pos.column or "<unknown column>"}.
-
-                This is most likely not what you want. In order to properly change the version of a package, override
-                both the `version` and `src` attributes:
-
-                hello.overrideAttrs (oldAttrs: rec {
-                  version = "1.0.0";
-                  src = pkgs.fetchurl {
-                    url = "mirror://gnu/hello/hello-''${version}.tar.gz";
-                    hash = "...";
-                  };
-                })
-
-                (To silence this warning, set `__intentionallyOverridingVersion = true` in your `overrideAttrs` call.)
-              ''
-              (prev // (removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
-          )
-            (lib.toExtension f0)
-            rattrs
+          final:
+          let
+            prev = rattrs final;
+            thisOverlay = lib.toExtension f0 final prev;
+            pos = builtins.unsafeGetAttrPos "version" thisOverlay;
+          in
+          lib.warnIf
+            (
+              prev ? src
+              && thisOverlay ? version
+              && prev ? version
+              # We could check that the version is actually distinct, but that
+              # would probably just delay the inevitable, or preserve tech debt.
+              # && prev.version != thisOverlay.version
+              && !(thisOverlay ? src)
+              && !(thisOverlay.__intentionallyOverridingVersion or false)
+            )
+            ''
+              ${
+                args.name or "${args.pname or "<unknown name>"}-${args.version or "<unknown version>"}"
+              } was overridden with `version` but not `src` at ${pos.file or "<unknown file>"}:${
+                toString pos.line or "<unknown line>"
+              }:${toString pos.column or "<unknown column>"}.
+
+              This is most likely not what you want. In order to properly change the version of a package, override
+              both the `version` and `src` attributes:
+
+              hello.overrideAttrs (oldAttrs: rec {
+                version = "1.0.0";
+                src = pkgs.fetchurl {
+                  url = "mirror://gnu/hello/hello-''${version}.tar.gz";
+                  hash = "...";
+                };
+              })
+
+              (To silence this warning, set `__intentionallyOverridingVersion = true` in your `overrideAttrs` call.)
+            ''
+            (prev // (removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
         );
 
       finalPackage = mkDerivationSimple overrideAttrs args;
