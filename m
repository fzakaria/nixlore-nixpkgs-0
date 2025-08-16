From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/phpfpm: utilize systemd ReloadSignal feature
Date: Sat, 16 Aug 2025 15:52:30 +0000
Message-ID: <434262.patch.866944f3342d@nixpkgs.nixlore.dev>
In-Reply-To: <434262@nixpkgs.nixlore.dev>
References: <434262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434262/commits/866944f3342d680229c4815d23db6f5e20886a6b
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/phpfpm/default.nix      | 16 +++++++++++++---
 pkgs/development/interpreters/php/service.nix    | 16 +++++++++++++---
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 48ee808ff810..77e7bc45edff 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -297,13 +297,23 @@ in
             ProtectHome = true;
             # XXX: We need AF_NETLINK to make the sendmail SUID binary from postfix work
             RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
-            Type = if cfg.settings.systemd_interval != 0 then "notify-reload" else "notify";
             ExecStart = "${poolOpts.phpPackage}/bin/php-fpm -y ${cfgFile} -c ${iniFile}";
-            ExecReload = "${pkgs.coreutils}/bin/kill -USR2 $MAINPID";
             RuntimeDirectory = "phpfpm";
             RuntimeDirectoryPreserve = true; # Relevant when multiple processes are running
             Restart = "always";
-          };
+          }
+          // (
+            if cfg.settings.systemd_interval != 0 then
+              {
+                Type = "notify-reload";
+                ReloadSignal = "USR2";
+              }
+            else
+              {
+                Type = "notify";
+                ExecReload = "${coreutils}/bin/kill -USR2 $MAINPID";
+              }
+          );
       }
     ) cfg.pools;
   };
diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
index 7a39eebbb037..ff0bf1c1b607 100644
--- a/pkgs/development/interpreters/php/service.nix
+++ b/pkgs/development/interpreters/php/service.nix
@@ -171,12 +171,22 @@ in
       documentation = [ "man:php-fpm(8)" ];
 
       serviceConfig = {
-        Type = if cfg.settings.systemd_interval != 0 then "notify-reload" else "notify";
-        ExecReload = "${coreutils}/bin/kill -USR2 $MAINPID";
         RuntimeDirectory = "php-fpm";
         RuntimeDirectoryPreserve = true;
         Restart = "always";
-      };
+      }
+      // (
+        if cfg.settings.systemd_interval != 0 then
+          {
+            Type = "notify-reload";
+            ReloadSignal = "USR2";
+          }
+        else
+          {
+            Type = "notify";
+            ExecReload = "${coreutils}/bin/kill -USR2 $MAINPID";
+          }
+      );
     };
 
   }
