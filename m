From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] lib/modules/mergeOptionDecls: inline getSubModules
Date: Tue, 10 Nov 2026 17:56:33 +0000
Message-ID: <586292.patch.1d9e22435ca4@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/1d9e22435ca43b4ee7c9dc10cce90ac7a5a71d39
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used very rarely (on the order of 0.03%), and saving the let variable
is much more significant.
---
 lib/modules.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 039cc29c510f..639331b95315 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1148,10 +1148,9 @@ let
                     "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
               else
                 { };
-            getSubModules = optOptions.type.getSubModules or null;
             submodules =
-              if getSubModules != null then
-                map (setDefaultModuleLocation opt._file) getSubModules ++ res.options
+              if optOptions.type.getSubModules or null != null then
+                map (setDefaultModuleLocation opt._file) optOptions.type.getSubModules ++ res.options
               else
                 res.options;
           in
@@ -1210,10 +1209,9 @@ let
     }:
     defs:
     let
-      getSubModules = options.type.getSubModules or null;
       type =
-        if getSubModules != null then
-          options.type.substSubModules (map (setDefaultModuleLocation _file) getSubModules)
+        if options.type.getSubModules or null != null then
+          options.type.substSubModules (map (setDefaultModuleLocation _file) options.type.getSubModules)
         else
           options.type or types.unspecified;
       defs' =
