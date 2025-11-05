From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] trivial-builders: flip most instances of `preferLocalBuild = true`
Date: Wed, 05 Nov 2025 17:10:08 +0000
Message-ID: <458878.patch.3dd44e91b200@nixpkgs.nixlore.dev>
In-Reply-To: <458878@nixpkgs.nixlore.dev>
References: <458878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458878/commits/3dd44e91b200fa4fd0bf01df8fae200c56efbfcb
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipped a small amount that are empty and derivations that intentionally
fail.
---
 doc/build-helpers/trivial-build-helpers.chapter.md | 7 ++-----
 pkgs/build-support/trivial-builders/default.nix    | 8 ++------
 2 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 9cfc87988695..198b42900ee5 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -346,10 +346,7 @@ Write a text file to the Nix store.
 
   Passed through to [`preferLocalBuild`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-preferLocalBuild) of the underlying call to `derivation`.
 
-  It defaults to `true`, as running the derivation's simple `builder` executable locally is assumed to be faster than network operations.
-  Set it to false if the `checkPhase` step is expensive.
-
-  Default: `true`
+  Default: `false`
 
 `derivationArgs` (Attribute set, _optional_)
 
@@ -381,7 +378,7 @@ writeTextFile {
     license = pkgs.lib.licenses.cc0;
   };
   allowSubstitutes = false;
-  preferLocalBuild = false;
+  preferLocalBuild = true;
 }
 ```
 :::
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 01a5225d70b1..d565e6fa3ddd 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -108,7 +108,7 @@ rec {
       meta ? { },
       passthru ? { },
       allowSubstitutes ? true,
-      preferLocalBuild ? true,
+      preferLocalBuild ? false,
       derivationArgs ? { },
     }:
     assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination && destination != "/")) ''
@@ -398,8 +398,6 @@ rec {
         inherit pname code;
         executable = true;
         passAsFile = [ "code" ];
-        # Pointless to do this on a remote machine.
-        preferLocalBuild = true;
         meta = {
           mainProgram = pname;
         };
@@ -577,7 +575,7 @@ rec {
         "${args_.pname}-${args_.version}",
       paths,
       stripPrefix ? "",
-      preferLocalBuild ? true,
+      preferLocalBuild ? false,
       allowSubstitutes ? true,
       postBuild ? "",
       failOnMissing ? stripPrefix == "",
@@ -672,7 +670,6 @@ rec {
     in
     runCommand name
       {
-        preferLocalBuild = true;
         passthru.entries = entries';
       }
       ''
@@ -1045,7 +1042,6 @@ rec {
             prePatch
             postPatch
             ;
-          preferLocalBuild = true;
           phases = "unpackPhase patchPhase installPhase";
           installPhase = "cp -R ./ $out";
         }
