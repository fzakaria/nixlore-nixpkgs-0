From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] writeTextFile: restructure with lib.extendMkDerivation
Date: Mon, 04 May 2026 09:23:46 +0000
Message-ID: <516396.patch.c1c905f3649f@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/c1c905f3649f4a77d82d83d6a5dc770dea7f2195
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 5115ed60569c..d916d6c28322 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -98,6 +98,15 @@ rec {
   # Docs in doc/build-helpers/trivial-build-helpers.chapter.md
   # See https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeTextFile
   writeTextFile =
+    lib.extendMkDerivation {
+      constructDrv = stdenvNoCC.mkDerivation;
+
+      excludeDrvArgNames = [
+        "derivationArgs"
+      ];
+
+      extendDrvArgs =
+        finalAttrs:
     {
       name,
       text,
@@ -111,9 +120,6 @@ rec {
       derivationArgs ? { },
       pos ? builtins.unsafeGetAttrPos "name" args,
     }@args:
-
-    stdenvNoCC.mkDerivation (
-      finalAttrs:
       {
         inherit
           pos
@@ -167,8 +173,11 @@ rec {
         "passAsFile"
         "meta"
         "passthru"
-      ]
-    );
+      ];
+
+      # `writeTextFile`'s set pattern doesn't have ellipses.
+      inheritFunctionArgs = false;
+    };
 
   # See doc/build-helpers/trivial-build-helpers.chapter.md
   # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-text-writing
