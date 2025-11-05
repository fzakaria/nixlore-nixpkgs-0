From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] trivial-builders: flip all `allowSubstitues = false` to true
Date: Wed, 05 Nov 2025 17:10:07 +0000
Message-ID: <458878.patch.116a1b33852a@nixpkgs.nixlore.dev>
In-Reply-To: <458878@nixpkgs.nixlore.dev>
References: <458878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458878/commits/116a1b33852a094a28e04bec44ce940f042cb10d
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These functions produce most of the derivations that have `allowSubstitutes`
set to `false` today.
---
 .../trivial-build-helpers.chapter.md          | 22 +++++--------------
 .../trivial-builders/default.nix              |  9 ++------
 2 files changed, 8 insertions(+), 23 deletions(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 25c49a79ee6b..9cfc87988695 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -33,16 +33,9 @@ runCommandWith :: {
 :   The derivation's name, which Nix will append to the store path; see [`mkDerivation`](#sec-using-stdenv).
 
 `runLocal` (Boolean)
-:   If set to `true` this forces the derivation to be built locally, not using [substitutes] nor remote builds.
+:   If set to `true` this forces the derivation to be built locally in the presence of remote builders.
     This is intended for very cheap commands (<1s execution time) which can be sped up by avoiding the network round-trip(s).
-    Its effect is to set [`preferLocalBuild = true`][preferLocalBuild] and [`allowSubstitutes = false`][allowSubstitutes].
-
-   ::: {.note}
-   This prevents the use of [substituters][substituter], so only set `runLocal` (or use `runCommandLocal`) when certain the user will
-   always have a builder for the `system` of the derivation. This should be true for most trivial use cases
-   (e.g., just copying some files to a different location or adding symlinks) because there the `system`
-   is usually the same as `builtins.currentSystem`.
-   :::
+    Its effect is to set [`preferLocalBuild = true`][preferLocalBuild].
 
 `stdenv` (Derivation)
 :   The [standard environment](#chap-stdenv) to use, defaulting to `pkgs.stdenv`
@@ -57,7 +50,6 @@ runCommandWith :: {
     You have to create a file or directory `$out` for Nix to be able to run the builder successfully.
     :::
 
-[allowSubstitutes]: https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-allowSubstitutes
 [preferLocalBuild]: https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-preferLocalBuild
 [substituter]: https://nix.dev/manual/nix/latest/glossary#gloss-substituter
 [substitutes]: https://nix.dev/manual/nix/latest/glossary#gloss-substitute
@@ -346,10 +338,7 @@ Write a text file to the Nix store.
 : Whether to allow substituting from a binary cache.
   Passed through to [`allowSubstitutes`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-allowSubstitutes) of the underlying call to `derivation`.
 
-  It defaults to `false`, as running the derivation's simple `builder` executable locally is assumed to be faster than network operations.
-  Set it to true if the `checkPhase` step is expensive.
-
-  Default: `false`
+  Default: `true`
 
 `preferLocalBuild` (Bool, _optional_)
 
@@ -357,7 +346,8 @@ Write a text file to the Nix store.
 
   Passed through to [`preferLocalBuild`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-preferLocalBuild) of the underlying call to `derivation`.
 
-  It defaults to `true` for the same reason `allowSubstitutes` defaults to `false`.
+  It defaults to `true`, as running the derivation's simple `builder` executable locally is assumed to be faster than network operations.
+  Set it to false if the `checkPhase` step is expensive.
 
   Default: `true`
 
@@ -390,7 +380,7 @@ writeTextFile {
   meta = {
     license = pkgs.lib.licenses.cc0;
   };
-  allowSubstitutes = true;
+  allowSubstitutes = false;
   preferLocalBuild = false;
 }
 ```
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index f2957b7bfe7b..01a5225d70b1 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -92,7 +92,6 @@ rec {
       }
       // (lib.optionalAttrs runLocal {
         preferLocalBuild = true;
-        allowSubstitutes = false;
       })
       // removeAttrs derivationArgs [ "passAsFile" ]
     );
@@ -108,7 +107,7 @@ rec {
       checkPhase ? "",
       meta ? { },
       passthru ? { },
-      allowSubstitutes ? false,
+      allowSubstitutes ? true,
       preferLocalBuild ? true,
       derivationArgs ? { },
     }:
@@ -343,7 +342,6 @@ rec {
         ;
       executable = true;
       destination = "/bin/${name}";
-      allowSubstitutes = true;
       preferLocalBuild = false;
       text = ''
         #!${runtimeShell}
@@ -402,7 +400,6 @@ rec {
         passAsFile = [ "code" ];
         # Pointless to do this on a remote machine.
         preferLocalBuild = true;
-        allowSubstitutes = false;
         meta = {
           mainProgram = pname;
         };
@@ -581,7 +578,7 @@ rec {
       paths,
       stripPrefix ? "",
       preferLocalBuild ? true,
-      allowSubstitutes ? false,
+      allowSubstitutes ? true,
       postBuild ? "",
       failOnMissing ? stripPrefix == "",
       ...
@@ -676,7 +673,6 @@ rec {
     runCommand name
       {
         preferLocalBuild = true;
-        allowSubstitutes = false;
         passthru.entries = entries';
       }
       ''
@@ -1050,7 +1046,6 @@ rec {
             postPatch
             ;
           preferLocalBuild = true;
-          allowSubstitutes = false;
           phases = "unpackPhase patchPhase installPhase";
           installPhase = "cp -R ./ $out";
         }
