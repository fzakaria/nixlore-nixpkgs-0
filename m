From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: avoid redundant bothHave closure and opt.options
Date: Mon, 02 Nov 2026 22:05:40 +0000
Message-ID: <582387.c6589643404@nixpkgs.nixlore.dev>
In-Reply-To: <582387@nixpkgs.nixlore.dev>
References: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387#issuecomment-6589643404
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Claude's favorite word (byte-identical) spotted in the commit message. I was aware that this could be cleaned up, but hadn't inlined it myself yet.

Diff looks fine, although I wonder if this function should instead be defined with something like `zipAttrsWith`, because these repeated merges have a really bad time complexity. Using a `foldl'` for single-element lists also seems like a bad idea.

While I'm here, here's another small cleanup patch:
```patch
From 5d2ed103758ed26c861c5ae6e5faff00f05d181f Mon Sep 17 00:00:00 2001
From: Eman Resu <elevenaka11@gmail.com>
Date: Mon, 2 Nov 2026 16:59:18 -0500
Subject: [PATCH] lib/modules: use a single let binding for mergeOptionDecls

---
 lib/modules.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 3c4cbf750b86..95a5ef065eba 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1072,7 +1072,12 @@ let
                   "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
             else
               { };
-
+          getSubModules = optOptions.type.getSubModules or null;
+          submodules =
+            if getSubModules != null then
+              map (setDefaultModuleLocation opt._file) getSubModules ++ res.options
+            else
+              res.options;
         in
         if
           (res ? default && optOptions ? default)
@@ -1084,14 +1089,6 @@ let
           throw
             "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
         else
-          let
-            getSubModules = optOptions.type.getSubModules or null;
-            submodules =
-              if getSubModules != null then
-                map (setDefaultModuleLocation opt._file) getSubModules ++ res.options
-              else
-                res.options;
-          in
           optOptions
           // res
           // {
-- 
2.56.0
```
