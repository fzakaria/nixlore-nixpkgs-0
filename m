From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] nixos/solanum: modernize and adjust permissions
Date: Thu, 26 Mar 2026 03:03:21 +0000
Message-ID: <503577.patch.4191a780d2db@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/4191a780d2dbcb07bd41441153222363d6b4a4d0
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/solanum.nix | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
index ffdaba5de246..d21056a2e9d5 100644
--- a/nixos/modules/services/networking/solanum.nix
+++ b/nixos/modules/services/networking/solanum.nix
@@ -12,7 +12,6 @@ let
     mkOption
     types
     ;
-  inherit (pkgs) solanum util-linux;
   cfg = config.services.solanum;
 
   configFile = pkgs.writeText "solanum.conf" cfg.config;
@@ -104,12 +103,28 @@ in
             configFile
           ];
           serviceConfig = {
-            ExecStart = "${solanum}/bin/solanum -foreground -logfile /dev/stdout -configfile /etc/solanum/ircd.conf -pidfile /run/solanum/ircd.pid";
-            ExecReload = "${util-linux}/bin/kill -HUP $MAINPID";
+            ExecStart = toString [
+              (lib.getExe pkgs.solanum)
+              "-foreground"
+              "-logfile"
+              "/dev/stdout"
+              "-configfile"
+              "/etc/solanum/ircd.conf"
+              "-pidfile"
+              "/run/solanum/ircd.pid"
+            ];
+            ExecReload = toString [
+              (lib.getExe' pkgs.util-linux "kill")
+              "-HUP"
+              "$MAINPID"
+            ];
             DynamicUser = true;
             User = "solanum";
             StateDirectory = "solanum";
+            StateDiectoryMode = "0750";
             RuntimeDirectory = "solanum";
+            RuntimeDirectoryMode = "0700";
+            UMask = "0027";
             LimitNOFILE = "${toString cfg.openFilesLimit}";
           };
         };
