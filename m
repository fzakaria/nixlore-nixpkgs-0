From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/34] nixos/glance: concatLists map -> concatMap
Date: Sun, 26 Oct 2025 11:12:55 +0000
Message-ID: <455788.patch.a5896915a245@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/a5896915a2451f142189339dc487a52dbf2adf35
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/glance.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
index 5541158d3310..bd51d9039820 100644
--- a/nixos/modules/services/web-apps/glance.nix
+++ b/nixos/modules/services/web-apps/glance.nix
@@ -9,6 +9,7 @@ let
 
   inherit (lib)
     catAttrs
+    concatMap
     concatMapStrings
     getExe
     mkEnableOption
@@ -19,7 +20,6 @@ let
     ;
 
   inherit (builtins)
-    concatLists
     isAttrs
     isList
     attrNames
@@ -184,9 +184,9 @@ in
                 if data ? _secret then
                   [ data ]
                 else
-                  concatLists (map (attr: findSecrets (getAttr attr data)) (attrNames data))
+                  concatMap (attr: findSecrets (getAttr attr data)) (attrNames data)
               else if isList data then
-                concatLists (map findSecrets data)
+                concatMap findSecrets data
               else
                 [ ];
             secretPaths = catAttrs "_secret" (findSecrets cfg.settings);
