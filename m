From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] splice: let a caller decide whether to actually splice
Date: Wed, 02 Sep 2026 15:50:19 +0000
Message-ID: <559193.patch.8c8d752a7107@nixpkgs.nixlore.dev>
In-Reply-To: <559193@nixpkgs.nixlore.dev>
References: <559193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559193/commits/8c8d752a7107588047d2c6d37ead99491d6ecea4
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`splicePackages` short-circuits to the identity when `pkgs == buildPackages`.
That is a performance measure, and it is sound for `pkgs` itself: when the
platforms coincide, every cross index of a package is the same package, so
there is nothing for a splice to choose between.

It does not follow for everything built on top of `pkgs`. A package set can
have a build set distinct from itself while the platforms coincide -- a set
that bootstraps is built by an earlier stage of itself, natively as much as
cross -- and there the splice is not an optimisation to skip but the mechanism
that picks the right copy.

So `actuallySplice` becomes an argument of `splicePackages`, defaulting to the
`pkgs`-level answer that the parameter now spells `defaultActuallySplice`.
Every existing caller gets exactly what it got before; one that knows better
about its own set can say so.

Nothing overrides it yet.

Claude-Session: https://claude.ai/code/session_01BwQR9EYka93ezNSwykVXN3
---
 pkgs/top-level/splice.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index e68815df0a51..49e6c6bff030 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -12,9 +12,15 @@
 # `__spliced.hostTarget` field for the run-time version.
 #
 # For performance reasons, rather than uniformally splice in all cases, we only
-# do so when `pkgs` and `buildPackages` are distinct. The `actuallySplice`
-# parameter there the boolean value of that equality check.
-lib: pkgs: actuallySplice:
+# do so when `pkgs` and `buildPackages` are distinct. The
+# `defaultActuallySplice` parameter there the boolean value of that equality
+# check.
+#
+# A caller of `splicePackages` may override it. That equality is a fact about
+# `pkgs`, and does not settle the question for everything built on top: a
+# package set that bootstraps has a build set distinct from itself whatever the
+# platforms are doing, and needs the splice regardless.
+lib: pkgs: defaultActuallySplice:
 
 let
   inherit (lib.customisation) mapCrossIndex renameCrossIndexFrom;
@@ -78,6 +84,7 @@ let
       pkgsHostHost,
       pkgsHostTarget,
       pkgsTargetTarget,
+      actuallySplice ? defaultActuallySplice,
     }@args:
     if actuallySplice then spliceReal (renameCrossIndexFrom "pkgs" args) else pkgsHostTarget;
 
@@ -107,7 +114,7 @@ let
         ;
     };
 
-  pkgsForCall = if actuallySplice then splicedPackages else pkgs;
+  pkgsForCall = if defaultActuallySplice then splicedPackages else pkgs;
 
 in
 
@@ -123,7 +130,8 @@ in
 
   newScope = extra: lib.callPackageWith (pkgsForCall // extra);
 
-  pkgs = if actuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;
+  pkgs =
+    if defaultActuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;
 
   # prefill 2 fields of the function for convenience
   makeScopeWithSplicing = lib.makeScopeWithSplicing splicePackages pkgs.newScope;
@@ -161,5 +169,5 @@ in
   # Haskell package sets need this because they reimplement their own
   # `newScope`.
   __splicedPackages =
-    if actuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;
+    if defaultActuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;
 }
