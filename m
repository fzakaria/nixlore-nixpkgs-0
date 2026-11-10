From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] lib/modules/mergeOptionDecls: inline variable
Date: Tue, 10 Nov 2026 17:56:34 +0000
Message-ID: <586292.patch.ac8ebc61fc94@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/ac8ebc61fc944a023075f61d2ee268a35c0dd716
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 639331b95315..255d0dbdc1de 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1148,11 +1148,6 @@ let
                     "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
               else
                 { };
-            submodules =
-              if optOptions.type.getSubModules or null != null then
-                map (setDefaultModuleLocation opt._file) optOptions.type.getSubModules ++ res.options
-              else
-                res.options;
           in
           if
             (res ? default && optOptions ? default)
@@ -1185,7 +1180,11 @@ let
                       }
                     ]
                 );
-              options = submodules;
+              options =
+                if optOptions.type.getSubModules or null != null then
+                  map (setDefaultModuleLocation opt._file) optOptions.type.getSubModules ++ res.options
+                else
+                  res.options;
             }
             // typeSet
         )
