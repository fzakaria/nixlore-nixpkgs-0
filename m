From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lib.modules: further performance cleanups
Date: Thu, 05 Nov 2026 17:55:45 +0000
Message-ID: <583396.c6665258414@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396#issuecomment-6665258414
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appreciate the look!

Will try to give this a good review today or tomorrow. In the meantime, I found these two patches as well, which you're free to incorporate if you like:
```patch
From 9703b733b8bea966d20d11bcdbc4e3d57dd7c0c4 Mon Sep 17 00:00:00 2001
From: Eman Resu <elevenaka11@gmail.com>
Date: Wed, 4 Nov 2026 20:08:58 -0500
Subject: [PATCH] lib/modules/isOptionDecl: avoid lookups in happy path

Most of the option, isOptionDecl returns true - so using `or`, we can
prevent two attrset lookups in that case.
---
 lib/modules.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 9d1e41b60f9b..839b4433aefb 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -896,10 +896,15 @@ let
         let
           loc = prefix ++ [ name ];
           defns' = rawDefinitionsByName.${name} or [ ];
+          # cases are:
+          # - m.options._type == "option" -> return true
+          # - m.options doesn't have an _type -> return false
+          # m.options._type is something else -> error
           isOptionDecl =
             m:
-            m.options ? _type
-            && (m.options._type == "option" || throwDeclarationTypeError loc m.options._type m._file);
+            m.options._type
+              or (if m.options ? _type then throwDeclarationTypeError loc m.options._type m._file else null)
+            == "option";
         in
         if all isOptionDecl decls then
           {
-- 
2.56.0
```
```patch
From d1d876e22272bdd1d56ade7fb7e2ffe28cfb9f09 Mon Sep 17 00:00:00 2001
From: Eman Resu <elevenaka11@gmail.com>
Date: Wed, 4 Nov 2026 20:45:26 -0500
Subject: [PATCH] lib/modules/dischargeProperties: avoid isBool

---
 lib/modules.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 839b4433aefb..c9a57431ccdd 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -22,7 +22,6 @@ let
     imap1
     init
     isAttrs
-    isBool
     isFunction
     oldestSupportedReleaseIsAtLeast
     isList
@@ -1455,8 +1454,10 @@ let
     def:
     if def ? _type then
       if def._type == "if" then
-        if isBool def.condition then
-          if def.condition then dischargeProperties def.content else [ ]
+        if def.condition == true then
+          dischargeProperties def.content
+        else if def.condition == false then
+          [ ]
         else
           throw "‘mkIf’ called with a non-Boolean condition"
       else if def._type == "merge" then
-- 
2.56.0
```
