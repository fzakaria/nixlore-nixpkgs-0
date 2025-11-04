From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/writefreely: add support for email smtp password
Date: Tue, 04 Nov 2025 14:12:27 +0000
Message-ID: <458481.patch.0bb0193a5093@nixpkgs.nixlore.dev>
In-Reply-To: <458481@nixpkgs.nixlore.dev>
References: <458481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458481/commits/0bb0193a5093fc33700118ca40ee3b769dc00752
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/writefreely.nix  | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
index f1571d0e0d5f..d4146cee067f 100644
--- a/nixos/modules/services/web-apps/writefreely.nix
+++ b/nixos/modules/services/web-apps/writefreely.nix
@@ -73,6 +73,10 @@ let
       pages_parent_dir = cfg.settings.server.pages_parent_dir or cfg.package.src;
       keys_parent_dir = cfg.settings.server.keys_parent_dir or cfg.stateDir;
     };
+
+    email = cfg.settings.email or { } // {
+      smtp_password = "#smtppass#";
+    };
   };
 
   configFile = format.generate "config.ini" settings;
@@ -105,9 +109,15 @@ let
     db_pass=${
       optionalString (cfg.database.passwordFile != null) "$(head -n1 ${cfg.database.passwordFile})"
     }
+    smtp_pass=${
+      optionalString (
+        cfg.email.smtpPasswordFile != null
+      ) ''$(printf '%s\n' "$(head -n1 ${cfg.email.smtpPasswordFile})" | sed -e 's/[\/&]/\\&/g')''
+    }
 
     cp -f ${configFile} '${cfg.stateDir}/config.ini'
     sed -e "s,#dbpass#,$db_pass,g" -i '${cfg.stateDir}/config.ini'
+    sed -e "s,#smtppass#,$smtp_pass,g" -i '${cfg.stateDir}/config.ini'
     chmod 440 '${cfg.stateDir}/config.ini'
 
     ${text}
@@ -292,6 +302,14 @@ in
       };
     };
 
+    email = {
+      smtpPasswordFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = "The file to load the password for the smtp email server.";
+      };
+    };
+
     nginx = {
       enable = mkOption {
         type = types.bool;
