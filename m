From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixosTests.botamusique: remove hexa from maintainers
Date: Wed, 17 Dec 2025 14:48:31 +0000
Message-ID: <471686.patch.fe75a7198345@nixpkgs.nixlore.dev>
In-Reply-To: <471686@nixpkgs.nixlore.dev>
References: <471686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471686/commits/fe75a7198345b4c0a3456f894d26df81372c0b18
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/botamusique.nix | 47 +++++++++++++++----------------------
 1 file changed, 19 insertions(+), 28 deletions(-)

diff --git a/nixos/tests/botamusique.nix b/nixos/tests/botamusique.nix
index 30a005aa49f9..2a5c23000235 100644
--- a/nixos/tests/botamusique.nix
+++ b/nixos/tests/botamusique.nix
@@ -1,39 +1,30 @@
-{
-  pkgs,
-  lib,
-  ...
-}:
-
 {
   name = "botamusique";
-  meta.maintainers = with lib.maintainers; [ hexa ];
 
   nodes = {
-    machine =
-      { config, ... }:
-      {
-        networking.extraHosts = ''
-          127.0.0.1 all.api.radio-browser.info
-        '';
-
-        services.murmur = {
-          enable = true;
-          registerName = "NixOS tests";
-        };
+    machine = {
+      networking.extraHosts = ''
+        127.0.0.1 all.api.radio-browser.info
+      '';
+
+      services.murmur = {
+        enable = true;
+        registerName = "NixOS tests";
+      };
 
-        services.botamusique = {
-          enable = true;
-          settings = {
-            server = {
-              channel = "NixOS tests";
-            };
-            bot = {
-              version = false;
-              auto_check_update = false;
-            };
+      services.botamusique = {
+        enable = true;
+        settings = {
+          server = {
+            channel = "NixOS tests";
+          };
+          bot = {
+            version = false;
+            auto_check_update = false;
           };
         };
       };
+    };
   };
 
   testScript = ''
