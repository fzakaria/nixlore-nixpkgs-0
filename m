From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] lib/modules/pushDownProperties: remove duplicate happy path check
Date: Wed, 02 Dec 2026 06:59:00 +0000
Message-ID: <596454.patch.ac73b147fd60@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/ac73b147fd608c727b054e2ddfed91bfcbb08299
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes stats look slightly worse, but it saves ? lookups everywhere.
---
 lib/modules.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 1610fa3b0c7d..58aa049173b5 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1479,6 +1479,11 @@ let
     to refer to the full configuration without creating an infinite
     recursion.
 
+    This function only works if `cfg` needs discharging. Callers should check
+    first:
+
+      if cfg ? _type then pushDownProperties cfg else [ cfg ]
+
     # Inputs
 
     `cfg`
@@ -1509,16 +1514,13 @@ let
           [ content ];
     in
     cfg:
-    if cfg ? _type then
-      if cfg._type == "if" then
-        pushDownContent (_: mkIf cfg.condition) cfg.content
-      else if cfg._type == "merge" then
-        concatMap pushDownProperties cfg.contents
-      else if cfg._type == "override" then
-        pushDownContent (_: mkOverride cfg.priority) cfg.content
-      # FIXME: handle mkOrder?
-      else
-        [ cfg ]
+    if cfg._type == "if" then
+      pushDownContent (_: mkIf cfg.condition) cfg.content
+    else if cfg._type == "merge" then
+      concatMap (cfg: if cfg ? _type then pushDownProperties cfg else [ cfg ]) cfg.contents
+    else if cfg._type == "override" then
+      pushDownContent (_: mkOverride cfg.priority) cfg.content
+    # FIXME: handle mkOrder?
     else
       [ cfg ];
 
@@ -1691,7 +1693,7 @@ let
                 inherit value;
               };
             }
-          )) (pushDownProperties value)
+          )) (if value ? _type then pushDownProperties value else [ value ])
         ) opt.definitionsWithLocations
       );
     in
