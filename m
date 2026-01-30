From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/postfix: re-add extraConfig option
Date: Fri, 30 Jan 2026 09:46:32 +0000
Message-ID: <485269.patch.df9f1ab32cee@nixpkgs.nixlore.dev>
In-Reply-To: <485269@nixpkgs.nixlore.dev>
References: <485269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485269/commits/df9f1ab32cee0236e36a3bea5bda58651af3c535
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need the extraConfig option to support migrations NixOS 25.05 -> 25.11
This option will be removed with 26.05
---
 nixos/modules/services/mail/postfix.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 7839796f1a91..232059349ed6 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -54,7 +54,7 @@ let
     in
     lib.concatStringsSep "\n" (
       lib.mapAttrsToList mkEntry (lib.filterAttrsRecursive (_: value: value != null) cfg.settings.main)
-    );
+    ) + "\n" + cfg.extraConfig;
 
   masterCfOptions =
     {
@@ -513,6 +513,14 @@ in
         description = "The format the alias map should have. Use regexp if you want to use regular expressions.";
       };
 
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        description = ''
+          Extra lines to be added verbatim to the main.cf configuration file.
+        '';
+      };
+
       settings = {
         main = lib.mkOption {
           type = lib.types.submodule {
@@ -1243,9 +1251,6 @@ in
     (lib.mkRemovedOptionModule [ "services" "postfix" "relayPort" ]
       "services.postfix.relayPort was removed in favor of services.postfix.settings.main.relayhost, which now takes a list of host:port."
     )
-    (lib.mkRemovedOptionModule [ "services" "postfix" "extraConfig" ]
-      "services.postfix.extraConfig was replaced by the structured freeform services.postfix.settings.main option."
-    )
     (lib.mkRenamedOptionModule
       [ "services" "postfix" "networks" ]
       [ "services" "postfix" "settings" "main" "mynetworks" ]
