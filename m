From: "khartahk" <khartahk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing: fix user service ExecStart when systemService = false
Date: Mon, 13 Apr 2026 20:06:50 +0000
Message-ID: <509705.patch.5858d166d057@nixpkgs.nixlore.dev>
In-Reply-To: <509705@nixpkgs.nixlore.dev>
References: <509705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509705/commits/5858d166d0571b8286b8fa6ab5b900195c7ad33f
X-GitHub-Login: khartahk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When systemService = false, systemd.packages installs the upstream
Syncthing package unit into /etc/systemd/user/. That unit is a static
file with ExecStart=/usr/bin/syncthing which does not exist on NixOS,
and has no --config/--data/--gui-address flags, so it ignores all
NixOS options and defaults to ~/.config/syncthing.

Fix by extracting ExecStart into a shared let binding and adding a
systemd.user.services.syncthing override that clears the upstream
ExecStart and sets the correct one using the evaluated NixOS options.
---
 .../modules/services/networking/syncthing.nix | 36 ++++++++++++-------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index dc338f783858..1cab0d080a69 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -73,6 +73,21 @@ let
 
   jq = "${pkgs.jq}/bin/jq";
   grep = lib.getExe pkgs.gnugrep;
+
+  execStart =
+    let
+      args = lib.escapeShellArgs (
+        (lib.cli.toCommandLineGNU { } {
+          "no-browser" = true;
+          "gui-address" = (if isUnixGui then "unix://" else "") + cfg.guiAddress;
+          "config" = cfg.configDir;
+          "data" = cfg.databaseDir;
+        })
+        ++ cfg.extraFlags
+      );
+    in
+    "${lib.getExe cfg.package} ${args}";
+
   updateConfig = pkgs.writers.writeBash "merge-syncthing-config" (
     ''
       set -efu
@@ -996,19 +1011,7 @@ in
                   install -Dm600 -o ${cfg.user} -g ${cfg.group} ${toString cfg.key} ${cfg.configDir}/key.pem
                 ''}
               ''}";
-          ExecStart =
-            let
-              args = lib.escapeShellArgs (
-                (lib.cli.toCommandLineGNU { } {
-                  "no-browser" = true;
-                  "gui-address" = cfg.guiAddress;
-                  "config" = cfg.configDir;
-                  "data" = cfg.databaseDir;
-                })
-                ++ cfg.extraFlags
-              );
-            in
-            "${lib.getExe cfg.package} ${args}";
+          ExecStart = execStart;
           RuntimeDirectory = "syncthing";
           MemoryDenyWriteExecute = true;
           NoNewPrivileges = true;
@@ -1049,5 +1052,12 @@ in
         };
       };
     };
+
+    # When systemService = false, systemd.packages installs the upstream package
+    # unit into /etc/systemd/user/. That unit has no --config/--data/--gui-address
+    # flags. Override ExecStart here so the NixOS-evaluated paths are used.
+    systemd.user.services.syncthing = mkIf (!cfg.systemService) {
+      serviceConfig.ExecStart = [ "" execStart ];
+    };
   };
 }
