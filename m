From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xrdp: actually use cfg.package parameter
Date: Wed, 15 Oct 2025 16:14:24 +0000
Message-ID: <452303.patch.1a792f517ffb@nixpkgs.nixlore.dev>
In-Reply-To: <452303@nixpkgs.nixlore.dev>
References: <452303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452303/commits/1a792f517ffbc994895eb811572adb271c897057
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found out that setting `services.xrdp.package` didn't fully work,
new package gets built and used, but actual service is still running the default
`pkgs.xrdp`. The only way to override was via overlays.

This PR should fix `package` parameter
---
 nixos/modules/services/networking/xrdp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index dd322f468f3b..bb7150732943 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -184,14 +184,14 @@ in
             fi
             if [ ! -s /run/xrdp/rsakeys.ini ]; then
               mkdir -p /run/xrdp
-              ${pkgs.xrdp}/bin/xrdp-keygen xrdp /run/xrdp/rsakeys.ini
+              ${cfg.package}/bin/xrdp-keygen xrdp /run/xrdp/rsakeys.ini
             fi
           '';
           serviceConfig = {
             User = "xrdp";
             Group = "xrdp";
             PermissionsStartOnly = true;
-            ExecStart = "${pkgs.xrdp}/bin/xrdp --nodaemon --port ${toString cfg.port} --config ${confDir}/xrdp.ini";
+            ExecStart = "${cfg.package}/bin/xrdp --nodaemon --port ${toString cfg.port} --config ${confDir}/xrdp.ini";
           };
         };
 
@@ -201,7 +201,7 @@ in
           description = "xrdp session manager";
           restartIfChanged = false; # do not restart on "nixos-rebuild switch". like "display-manager", it can have many interactive programs as children
           serviceConfig = {
-            ExecStart = "${pkgs.xrdp}/bin/xrdp-sesman --nodaemon --config ${confDir}/sesman.ini";
+            ExecStart = "${cfg.package}/bin/xrdp-sesman --nodaemon --config ${confDir}/sesman.ini";
             ExecStop = "${pkgs.coreutils}/bin/kill -INT $MAINPID";
           };
         };
