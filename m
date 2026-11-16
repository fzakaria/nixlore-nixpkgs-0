From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] pkgs/fetchgithub: use simpler logic for fetchgit/fetchzip selection
Date: Mon, 16 Nov 2026 14:53:00 +0000
Message-ID: <589054.patch.4db5804beefd@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/4db5804beefd5e32753d1ac40c0800ad91aed9c8
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than running a mapAttrs, we simply check if any of the specified
args are different from their fetchzip defaults. This form of iteration
should be faster, as `repo`, `owner`, rev`, and `hash`` are typically
the only args to be set.
---
 pkgs/build-support/fetchgithub/default.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 9cd24a3c3b28..146d974dbabc 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -6,6 +6,7 @@
 }@args:
 let
   inherit (lib)
+    any
     attrNames
     functionArgs
     intersectAttrs
@@ -91,14 +92,15 @@ decorate (
     || throw "${functionName} requires one of either `rev` or `tag` to be provided (not both).";
 
   let
-    useFetchGit =
-      mapAttrs (
-        name: nonNullDefault:
-        if args ? ${name} && (useFetchGitArgsDefaultNullable ? ${name} -> args.${name} != null) then
-          args.${name}
-        else
-          nonNullDefault
-      ) useFetchGitargsDefaultNonNull != useFetchGitargsDefaultNonNull;
+    useFetchGit = any (
+      arg:
+      # this argument determines whether to use fetchzip
+      useFetchGitargsDefaultNonNull ? ${arg}
+      # it's different from the fetchzip default
+      && useFetchGitargsDefaultNonNull.${arg} != args.${arg}
+      # and it's not a null attribute that's allowed to be null
+      && !(args.${arg} == null && useFetchGitArgsDefaultNullable ? ${arg})
+    ) (attrNames args);
 
     position = (
       if args.meta.description or null != null then
