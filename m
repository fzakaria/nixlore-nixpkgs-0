From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] {nixos/uptimed,uptimed}: add `settings`, render to `/etc/uptimed/uptimed.conf`
Date: Sat, 06 Sep 2025 11:34:32 +0000
Message-ID: <440650.patch.d38204913395@nixpkgs.nixlore.dev>
In-Reply-To: <440650@nixpkgs.nixlore.dev>
References: <440650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440650/commits/d38204913395fcb16f8f0dedfae272ba6c5df334
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also moves the PID file to `/run/uptimed/pid`.
---
 nixos/modules/services/system/uptimed.nix | 73 ++++++++++++++++++++++-
 pkgs/by-name/up/uptimed/package.nix       |  6 ++
 2 files changed, 78 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/uptimed.nix b/nixos/modules/services/system/uptimed.nix
index 1eda6da84335..10f412c39629 100644
--- a/nixos/modules/services/system/uptimed.nix
+++ b/nixos/modules/services/system/uptimed.nix
@@ -7,6 +7,7 @@
 let
   cfg = config.services.uptimed;
   stateDir = "/var/lib/uptimed";
+  runtimeDir = "/run/uptimed";
 in
 {
   options = {
@@ -19,6 +20,61 @@ in
           your highest uptimes.
         '';
       };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = with lib.types; attrsOf (either str (listOf str));
+          options = {
+            PIDFILE = lib.mkOption {
+              type = lib.types.path;
+              default = "${runtimeDir}/pid";
+              description = "Where to put uptimed's PID file";
+            };
+
+            SEND_EMAIL = lib.mkOption {
+              type = lib.types.enum [
+                "0"
+                "1"
+                "2"
+                "3"
+              ];
+              default = "0";
+              description = ''
+                Whether to send email. This assumes that you have a working MTA on your system.
+
+                - `0`: off
+                - `1`: on
+                - `2`: only for milestones
+                - `3`: only for records
+              '';
+            };
+
+            SENDMAIL = lib.mkOption {
+              type = lib.types.path;
+              default = "${pkgs.system-sendmail}/bin/sendmail -t";
+              defaultText = lib.literalExpression ''"''${pkgs.system-sendmail}/bin/sendmail -t"'';
+              description = ''
+                The command to use for sending mail.
+
+                The command needs to be {command}`sendmail` compatible.
+              '';
+            };
+
+            EMAIL = lib.mkOption {
+              type = lib.types.str;
+              description = "Which email to send";
+              example = "someone@example.com";
+              default = "root@localhost";
+            };
+          };
+        };
+        default = { };
+        description = ''
+          Settings for {file}`uptimed.conf`.
+
+          For available options, see <https://github.com/rpodgorny/uptimed/blob/master/etc/uptimed.conf-dist>.
+        '';
+      };
     };
   };
 
@@ -42,8 +98,23 @@ in
         PrivateNetwork = "yes";
         NoNewPrivileges = "yes";
         StateDirectory = [ "uptimed" ];
+        RuntimeDirectory = [ "uptimed" ];
         InaccessibleDirectories = "/home";
-        ExecStart = "${pkgs.uptimed}/sbin/uptimed -f -p ${stateDir}/pid";
+        ExecStart = "${pkgs.uptimed}/sbin/uptimed -f";
+
+        BindReadOnlyPaths =
+          let
+            configFile = lib.pipe cfg.settings [
+              (lib.mapAttrsToList (
+                k: v: if builtins.isList v then lib.mapConcatStringsSep "\n" (v': "${k}=${v'}") v else "${k}=${v}"
+              ))
+              (lib.concatStringsSep "\n")
+              (pkgs.writeText "uptimed.conf")
+            ];
+          in
+          [
+            "${configFile}:/etc/uptimed/uptimed.conf"
+          ];
       };
 
       preStart = ''
diff --git a/pkgs/by-name/up/uptimed/package.nix b/pkgs/by-name/up/uptimed/package.nix
index adfdb5b0e334..c492161ddf4a 100644
--- a/pkgs/by-name/up/uptimed/package.nix
+++ b/pkgs/by-name/up/uptimed/package.nix
@@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace libuptimed/urec.h \
       --replace /var/spool /var/lib
+
+    substituteInPlace Makefile.am \
+      --replace-fail '$(sysconfdir)/uptimed.conf' '/etc/uptimed/uptimed.conf'
+
+    substituteInPlace src/Makefile.am \
+      --replace-fail '$(sysconfdir)/uptimed.conf' '/etc/uptimed/uptimed.conf'
   '';
 
   meta = with lib; {
