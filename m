From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/56] Revert "toGNUCommandLine: Unwrap value if set by mkForce/mkOverride"
Date: Tue, 22 Jul 2025 00:24:06 +0000
Message-ID: <427276.patch.bd9c3f496646@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/bd9c3f496646515b77ffaf0a4cf87f0cf0a48afb
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2e8c0beec1c6dbf66dc4e9d000d3518675df7a74.
---
 lib/cli.nix | 30 +++++++-----------------------
 1 file changed, 7 insertions(+), 23 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index ca41929d709b..590ba691d386 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -118,16 +118,6 @@ rec {
 
       mkList ? k: v: lib.concatMap (mkOption k) v,
 
-      # any preprocessing of an attribute value of type "override"
-      # before we attempt to convert it to a command line option;
-      # by default we extract its "content" attribute.
-      #
-      # See also the mention of this attribute in the comments for `mkOption`.
-      unwrapOverride ? v: v.content,
-
-      # NOTE: If you modify this attribute to support attrsets that might
-      # have a "_type" attribute named "override", then consider whether
-      # to also specify a non-default value for `unwrapOverride`.
       mkOption ?
         k: v:
         if v == null then
@@ -145,19 +135,13 @@ rec {
     options:
     let
       render =
-        k: raw:
-        let
-          v = if lib.isType "override" raw then
-              unwrapOverride raw
-            else
-              raw;
-        in
-          if builtins.isBool v then
-            mkBool k v
-          else if builtins.isList v then
-            mkList k v
-          else
-            mkOption k v;
+        k: v:
+        if builtins.isBool v then
+          mkBool k v
+        else if builtins.isList v then
+          mkList k v
+        else
+          mkOption k v;
 
     in
     builtins.concatLists (lib.mapAttrsToList render options);
