From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/75] nixos/glance: concatLists map -> concatMap
Date: Mon, 22 Sep 2025 23:31:55 +0000
Message-ID: <445357.patch.4df3e6d63a50@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/4df3e6d63a50a30445092c19aaeef4cd266a4623
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/glance.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
index bfa5670650dd..b05cee665fa6 100644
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
