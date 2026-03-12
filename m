From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeOverridable: set meta.position
Date: Thu, 12 Mar 2026 01:03:08 +0000
Message-ID: <499103.patch.2f580df8fe51@nixpkgs.nixlore.dev>
In-Reply-To: <499103@nixpkgs.nixlore.dev>
References: <499103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499103/commits/2f580df8fe5183a006e8413b109fc47cde5ba874
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix                   | 42 ++++++++++++++++++--
 pkgs/stdenv/generic/make-derivation.nix | 52 +++++++++++++++----------
 2 files changed, 69 insertions(+), 25 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index dfdb64cbf3e2..730c409e2fa2 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -151,6 +151,37 @@ rec {
     :::
   */
   makeOverridable =
+    let
+      positionFrom =
+        attrs:
+        if attrs == { } then
+          null
+        else
+          let
+            loc = unsafeGetAttrPos (head (attrNames attrs)) attrs;
+          in
+          if loc == null then null else "${loc.file}:${toString loc.line}";
+      updateMeta =
+        position: result:
+        if position != null && isDerivation result && result ? meta then
+          extendDerivation true {
+            meta = result.meta // {
+              inherit position;
+            };
+
+            # extendDerivation is weird about this and I'm afraid to change it
+            # with all the TODOs floating around in there. If you do, check
+            # that
+            #
+            #     ((pkg.override ...).dev.overrideAttrs ...).outputName == "dev"
+            #
+            # for a package with a dev output, which is not true right now
+            # unless I do this.
+            ${if result ? overrideAttrs then "overrideAttrs" else null} = result.overrideAttrs;
+          } result
+        else
+          result;
+    in
     f:
     let
       # Creates a functor with the same arguments as f
@@ -178,9 +209,6 @@ rec {
       let
         result = f origArgs;
 
-        # Changes the original arguments with (potentially a function that returns) a set of new attributes
-        overrideWith = newArgs: origArgs // (if isFunction newArgs then newArgs origArgs else newArgs);
-
         # Re-call the function but with different arguments
         overrideArgs = mirrorArgs (
           /**
@@ -190,7 +218,13 @@ rec {
 
             This function was provided by `lib.makeOverridable`.
           */
-          newArgs: makeOverridable f (overrideWith newArgs)
+          newArgs:
+          let
+            overlay = if isFunction newArgs then newArgs origArgs else newArgs;
+          in
+          makeOverridable (mirrorArgs (finalArgs: updateMeta (positionFrom overlay) (f finalArgs))) (
+            origArgs // overlay
+          )
         );
         # Change the result of the function call by applying g to it
         overrideResult = g: makeOverridable (mirrorArgs (args: g (f args))) origArgs;
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 5177b2245f1b..f5ef2f8ef551 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -96,6 +96,7 @@ let
               let
                 prev = f final;
                 thisOverlay = overlay final prev;
+                pos = builtins.unsafeGetAttrPos (head (attrNames thisOverlay)) thisOverlay;
                 warnForBadVersionOverride = (
                   prev ? src
                   && thisOverlay ? version
@@ -108,28 +109,37 @@ let
                 );
                 pname = args.pname or "<unknown name>";
                 version = args.version or "<unknown version>";
-                pos = builtins.unsafeGetAttrPos "version" thisOverlay;
+                versionPos = builtins.unsafeGetAttrPos "version" thisOverlay;
               in
-              lib.warnIf warnForBadVersionOverride ''
-                ${
-                  args.name or "${pname}-${version}"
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
-              '' (prev // (removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
+              if thisOverlay == { } then
+                prev
+              else
+                lib.warnIf warnForBadVersionOverride
+                  ''
+                    ${args.name or "${pname}-${version}"} was overridden with `version` but not `src` at ${
+                      versionPos.file or "<unknown file>"
+                    }:${toString versionPos.line or "<unknown line>"}:${
+                      toString versionPos.column or "<unknown column>"
+                    }.
+
+                    This is most likely not what you want. In order to properly change the version of a package, override
+                    both the `version` and `src` attributes:
+
+                    hello.overrideAttrs (oldAttrs: rec {
+                      version = "1.0.0";
+                      src = pkgs.fetchurl {
+                        url = "mirror://gnu/hello/hello-''${version}.tar.gz";
+                        hash = "...";
+                      };
+                    })
+
+                    (To silence this warning, set `__intentionallyOverridingVersion = true` in your `overrideAttrs` call.)
+                  ''
+                  (
+                    prev
+                    // removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]
+                    // optionalAttrs (pos != null) { inherit pos; }
+                  )
             );
         in
         makeDerivationExtensible (extends' (lib.toExtension f0) rattrs);
