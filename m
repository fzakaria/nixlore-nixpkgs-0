From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writeShellApplication: fix meta.position
Date: Thu, 16 Apr 2026 10:41:16 +0000
Message-ID: <510557.patch.5605871d9674@nixpkgs.nixlore.dev>
In-Reply-To: <510557@nixpkgs.nixlore.dev>
References: <510557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510557/commits/5605871d96747e608cb4119d8c45d92d7dc00543
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids getting random pings when the trivial builders are changed.
---
 pkgs/build-support/trivial-builders/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 94b7d04e0d22..4c7a35e15bb6 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -109,6 +109,7 @@ rec {
       allowSubstitutes ? false,
       preferLocalBuild ? true,
       derivationArgs ? { },
+      pos ? builtins.unsafeGetAttrPos "name" args,
     }@args:
     assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination && destination != "/")) ''
       destination must be an absolute path, relative to the derivation's out path,
@@ -123,8 +124,8 @@ rec {
     runCommand name
       (
         {
-          pos = builtins.unsafeGetAttrPos "name" args;
           inherit
+            pos
             text
             executable
             checkPhase
@@ -261,6 +262,7 @@ rec {
       inheritPath ? true,
     }@args:
     writeTextFile {
+      pos = builtins.unsafeGetAttrPos "name" args;
       inherit
         name
         meta
