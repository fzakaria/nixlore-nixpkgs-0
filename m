From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/phpfpm: set systemd Type to notify-reload when possible
Date: Sat, 16 Aug 2025 15:52:29 +0000
Message-ID: <434262.patch.071b0f2bc98b@nixpkgs.nixlore.dev>
In-Reply-To: <434262@nixpkgs.nixlore.dev>
References: <434262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434262/commits/071b0f2bc98bb44caab55a58e914725a7bb1efab
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/phpfpm/default.nix | 3 ++-
 pkgs/development/interpreters/php/service.nix         | 4 +++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 6bfc010bb463..48ee808ff810 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -264,6 +264,7 @@ in
     services.phpfpm.settings = {
       error_log = "syslog";
       daemonize = false;
+      systemd_interval = lib.mkDefault 10;
     };
 
     systemd.slices.system-phpfpm = {
@@ -296,7 +297,7 @@ in
             ProtectHome = true;
             # XXX: We need AF_NETLINK to make the sendmail SUID binary from postfix work
             RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
-            Type = "notify";
+            Type = if cfg.settings.systemd_interval != 0 then "notify-reload" else "notify";
             ExecStart = "${poolOpts.phpPackage}/bin/php-fpm -y ${cfgFile} -c ${iniFile}";
             ExecReload = "${pkgs.coreutils}/bin/kill -USR2 $MAINPID";
             RuntimeDirectory = "phpfpm";
diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
index 06b1247c5e20..7a39eebbb037 100644
--- a/pkgs/development/interpreters/php/service.nix
+++ b/pkgs/development/interpreters/php/service.nix
@@ -155,6 +155,7 @@ in
     php-fpm.settings = {
       error_log = "syslog";
       daemonize = false;
+      systemd_interval = lib.mkDefault 10;
     };
 
     process.argv = [
@@ -170,7 +171,7 @@ in
       documentation = [ "man:php-fpm(8)" ];
 
       serviceConfig = {
-        Type = "notify";
+        Type = if cfg.settings.systemd_interval != 0 then "notify-reload" else "notify";
         ExecReload = "${coreutils}/bin/kill -USR2 $MAINPID";
         RuntimeDirectory = "php-fpm";
         RuntimeDirectoryPreserve = true;
@@ -185,6 +186,7 @@ in
       conditions = [ "service/syslogd/ready" ];
       reload = "${coreutils}/bin/kill -USR2 $MAINPID";
       notify = "systemd";
+      nohup = cfg.settings.systemd_interval == 0;
     };
   };
 
