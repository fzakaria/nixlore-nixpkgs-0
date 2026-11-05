From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] lib/modules: inline isOption usage
Date: Thu, 05 Nov 2026 08:14:00 +0000
Message-ID: <583510.patch.52d7933d1c86@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/52d7933d1c86487968a1ebc876ef517aae5d2692
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We inline other similar functions within this file, and this is a key
improvement for some contexts.
---
 lib/modules.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 3eeb35b33aaf..967899b035af 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -55,7 +55,6 @@ let
     zipAttrsWith
     ;
   inherit (lib.options)
-    isOption
     mkOption
     showDefs
     showFiles
@@ -276,11 +275,10 @@ let
 
       config =
         let
-
           # For definitions that have an associated option
           declaredConfig =
             let
-              recurse = mapAttrs (n: v: if isOption v then v.value else recurse v);
+              recurse = mapAttrs (n: v: if v._type or null == "option" then v.value else recurse v);
             in
             recurse options;
 
@@ -876,7 +874,7 @@ let
       # Convert an option tree decl to a submodule option decl
       optionTreeToOption =
         decl:
-        if isOption decl.options then
+        if decl.options._type or null == "option" then
           decl
         else
           decl
@@ -957,7 +955,7 @@ let
             }
           else
             let
-              nonOptions = filter (m: !isOption m.options) decls;
+              nonOptions = filter (m: m.options._type or null != "option") decls;
             in
             throw "The option `${showOption loc}' in module `${(head optionDecls)._file}' would be a parent of the following options, but its type `${
               (head optionDecls).options.type.description or "<no description>"
