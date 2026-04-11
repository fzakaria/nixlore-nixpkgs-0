From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] srcOnly tests, packages-info: read non-public attrs via `internals`
Date: Sat, 11 Apr 2026 15:42:18 +0000
Message-ID: <509008.patch.4e0392a064a8@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/4e0392a064a885bf99eb87d4ebd50ea59b9a937a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkPackage` deliberately keeps `stdenv`, `system`, and raw
`stdenvArgs` (e.g. `patches`) off the user-facing package surface;
the presence of an `internals` access in consumer code flags the
dependency as something to revisit. Port the two consumers in this
tree that read those attrs directly:

- `pkgs/build-support/src-only/tests.nix` reads `drv.stdenv` (in
  `getEquivAttrs`) and `hello.patches` (when assembling the
  freeform comparison input). Source both via `pkg.internals`,
  with a fallback to the legacy attribute for non-`mkPackage`
  derivations in the `getEquivAttrs` path.
- `pkgs/top-level/packages-info.nix` reads `pkg.system` for every
  derivation in the tree. Fall through to
  `pkg.internals.drvAttrs.system` for `mkPackage`-based packages.

Avoids reintroducing the blanket `extendDerivation`-style merge
of `stdenvArgs` onto `public` discussed in PR review.
---
 pkgs/build-support/src-only/tests.nix | 15 +++++++++++++--
 pkgs/top-level/packages-info.nix      |  7 ++++++-
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/src-only/tests.nix b/pkgs/build-support/src-only/tests.nix
index 039fd9eb9bb4..51641f9a8e14 100644
--- a/pkgs/build-support/src-only/tests.nix
+++ b/pkgs/build-support/src-only/tests.nix
@@ -27,7 +27,14 @@ let
         }
       );
     in
-    drv'.passedAttrs // { inherit (drv') stdenv; };
+    drv'.passedAttrs
+    // {
+      # `mkPackage`-based derivations keep `stdenv` off the user-
+      # facing surface, so reach into `internals` for it. Falls
+      # back to `drv'.stdenv` for legacy `stdenv.mkDerivation`
+      # derivations.
+      stdenv = drv'.internals.stdenv or drv'.stdenv;
+    };
 
   canEvalDrv = drv: (builtins.tryEval drv.drvPath).success;
 
@@ -53,8 +60,12 @@ let
       pname
       version
       src
-      patches
       ;
+    # `patches` is not on `mkPackage`'s user-facing surface; reach
+    # into `internals` for it (`hello`'s layer keeps `src` on
+    # `public` because other packages re-use it, but `patches` has
+    # no such consumer).
+    inherit (hello.internals.stdenvArgs) patches;
   };
   helloDrvSimpleSrc = srcOnly helloDrvSimple;
   helloDrvSimpleSrcFreeform = srcOnly {
diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
index 04f5f42cdfaa..7c806ad88974 100644
--- a/pkgs/top-level/packages-info.nix
+++ b/pkgs/top-level/packages-info.nix
@@ -20,8 +20,13 @@ let
                   meta
                   name
                   outputName
-                  system
                   ;
+                # `mkPackage`-based packages keep `system` off the
+                # user-facing surface; fall through to
+                # `internals.drvAttrs.system` for those. Legacy
+                # `stdenv.mkDerivation` derivations expose `system`
+                # via `extendDerivation`.
+                system = value.system or value.internals.drvAttrs.system;
                 ${if value ? "outputs" then "outputs" else null} = lib.listToAttrs (
                   lib.map (x: {
                     name = x;
