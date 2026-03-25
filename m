From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firewalld: convert bool settings to yes/no
Date: Wed, 25 Mar 2026 04:13:26 +0000
Message-ID: <503248.patch.da6e57e100d1@nixpkgs.nixlore.dev>
In-Reply-To: <503248@nixpkgs.nixlore.dev>
References: <503248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503248/commits/da6e57e100d1a1aaade10e39e467136b22eb36ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ddc937bee84b47489978fc275d9b642c37ea8b3)
---
 .../services/networking/firewalld/settings.nix    | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/firewalld/settings.nix b/nixos/modules/services/networking/firewalld/settings.nix
index d47e56aac17d..4bfe864d25d3 100644
--- a/nixos/modules/services/networking/firewalld/settings.nix
+++ b/nixos/modules/services/networking/firewalld/settings.nix
@@ -1,20 +1,20 @@
 {
   config,
   lib,
-  pkgs,
   ...
 }:
 
 let
   cfg = config.services.firewalld;
-  format = pkgs.formats.keyValue { };
   inherit (lib) mkOption;
   inherit (lib.types)
+    attrsOf
     bool
     commas
     either
     enum
     nonEmptyStr
+    oneOf
     separatedString
     submodule
     ;
@@ -27,7 +27,10 @@ in
     '';
     default = { };
     type = submodule {
-      freeformType = format.type;
+      freeformType = attrsOf (oneOf [
+        bool
+        nonEmptyStr
+      ]);
       options = {
         DefaultZone = mkOption {
           type = nonEmptyStr;
@@ -191,8 +194,8 @@ in
       }
     ];
 
-    environment.etc."firewalld/firewalld.conf" = {
-      source = format.generate "firewalld.conf" cfg.settings;
-    };
+    environment.etc."firewalld/firewalld.conf".text = lib.concatMapAttrsStringSep "\n" (
+      k: v: "${k}=${if lib.isBool v then lib.boolToYesNo v else v}"
+    ) cfg.settings;
   };
 }
