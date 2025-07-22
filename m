From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/55] toGNUCommandLine: Unwrap value if set by mkForce/mkOverride
Date: Tue, 22 Jul 2025 00:26:13 +0000
Message-ID: <427277.patch.2e8c0beec1c6@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/2e8c0beec1c6dbf66dc4e9d000d3518675df7a74
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original commit:
commit 3e855a0332da0a967948647130297732d3cca529
Author: John Carey <jcarey@arista.com>
Date:   Thu Dec 1 10:36:50 2022 -0800

    toGNUCommandLine: Unwrap value if set by mkForce/mkOverride

    mkForce/mkOverride place the desired content in the "content"
    attribute of an attrset, often changing the type of the option.

    By default "toGNUCommandLine" will now unwrap such a wrapped value
    instead of failing, though overrides to "mkOption" option will
    change this behavior and may add other support for attrsets.
---
 lib/cli.nix | 30 +++++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index 590ba691d386..ca41929d709b 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -118,6 +118,16 @@ rec {
 
       mkList ? k: v: lib.concatMap (mkOption k) v,
 
+      # any preprocessing of an attribute value of type "override"
+      # before we attempt to convert it to a command line option;
+      # by default we extract its "content" attribute.
+      #
+      # See also the mention of this attribute in the comments for `mkOption`.
+      unwrapOverride ? v: v.content,
+
+      # NOTE: If you modify this attribute to support attrsets that might
+      # have a "_type" attribute named "override", then consider whether
+      # to also specify a non-default value for `unwrapOverride`.
       mkOption ?
         k: v:
         if v == null then
@@ -135,13 +145,19 @@ rec {
     options:
     let
       render =
-        k: v:
-        if builtins.isBool v then
-          mkBool k v
-        else if builtins.isList v then
-          mkList k v
-        else
-          mkOption k v;
+        k: raw:
+        let
+          v = if lib.isType "override" raw then
+              unwrapOverride raw
+            else
+              raw;
+        in
+          if builtins.isBool v then
+            mkBool k v
+          else if builtins.isList v then
+            mkList k v
+          else
+            mkOption k v;
 
     in
     builtins.concatLists (lib.mapAttrsToList render options);
