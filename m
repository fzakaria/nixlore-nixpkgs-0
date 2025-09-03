From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Refactor aria2 service configuration and assertions
Date: Wed, 03 Sep 2025 00:05:24 +0000
Message-ID: <439746.patch.84b59289f0e0@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746/commits/84b59289f0e0503fd9c135527fce2efe53986d41
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/aria2.nix | 101 ++++++++++----------
 1 file changed, 51 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index 8c627b85f951..861d874a0b99 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -190,57 +190,58 @@ in
       };
     })
     (lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = cfg.settings.enable-rpc;
-        message = "RPC has to be enabled, the default module option takes care of that.";
-      }
-      {
-        assertion = !(cfg.settings ? rpc-secret);
-        message = "Set the RPC secret through services.aria2.rpcSecretFile so it will not end up in the world-readable nix store.";
-      }
-    ];
-
-    users.users.aria2 = {
-      group = "aria2";
-      uid = config.ids.uids.aria2;
-      description = "aria2 user";
-      home = homeDir;
-      createHome = false;
-    };
-
-    users.groups.aria2.gid = config.ids.gids.aria2;
-
-    systemd.tmpfiles.rules = [
-      "d '${homeDir}' 0770 aria2 aria2 - -"
-      "d '${config.services.aria2.settings.dir}' ${config.services.aria2.downloadDirPermission} aria2 aria2 - -"
-    ];
-
-    systemd.services.aria2 = {
-      description = "aria2 Service";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      preStart = ''
-        if [[ ! -e "${cfg.settings.save-session}" ]]
-        then
-          touch "${cfg.settings.save-session}"
-        fi
-        cp -f "${pkgs.writeText "aria2.conf" (customToKeyValue cfg.settings)}" "${cfg.settings.conf-path}"
-        chmod +w "${cfg.settings.conf-path}"
-        echo "rpc-secret=$(cat "$CREDENTIALS_DIRECTORY/rpcSecretFile")" >> "${cfg.settings.conf-path}"
-      '';
-
-      serviceConfig = {
-        Restart = "on-abort";
-        ExecStart = "${pkgs.aria2}/bin/aria2c --conf-path=${cfg.settings.conf-path}";
-        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
-        User = "aria2";
-        Group = "aria2";
-        LoadCredential = "rpcSecretFile:${cfg.rpcSecretFile}";
-        UMask = cfg.serviceUMask;
+      assertions = [
+        {
+          assertion = cfg.settings.enable-rpc;
+          message = "RPC has to be enabled, the default module option takes care of that.";
+        }
+        {
+          assertion = !(cfg.settings ? rpc-secret);
+          message = "Set the RPC secret through services.aria2.rpcSecretFile so it will not end up in the world-readable nix store.";
+        }
+      ];
+  
+      users.users.aria2 = {
+        group = "aria2";
+        uid = config.ids.uids.aria2;
+        description = "aria2 user";
+        home = homeDir;
+        createHome = false;
       };
-    };
-  })];
+  
+      users.groups.aria2.gid = config.ids.gids.aria2;
+  
+      systemd.tmpfiles.rules = [
+        "d '${homeDir}' 0770 aria2 aria2 - -"
+        "d '${config.services.aria2.settings.dir}' ${config.services.aria2.downloadDirPermission} aria2 aria2 - -"
+      ];
+  
+      systemd.services.aria2 = {
+        description = "aria2 Service";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        preStart = ''
+          if [[ ! -e "${cfg.settings.save-session}" ]]
+          then
+            touch "${cfg.settings.save-session}"
+          fi
+          cp -f "${pkgs.writeText "aria2.conf" (customToKeyValue cfg.settings)}" "${cfg.settings.conf-path}"
+          chmod +w "${cfg.settings.conf-path}"
+          echo "rpc-secret=$(cat "$CREDENTIALS_DIRECTORY/rpcSecretFile")" >> "${cfg.settings.conf-path}"
+        '';
+  
+        serviceConfig = {
+          Restart = "on-abort";
+          ExecStart = "${pkgs.aria2}/bin/aria2c --conf-path=${cfg.settings.conf-path}";
+          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+          User = "aria2";
+          Group = "aria2";
+          LoadCredential = "rpcSecretFile:${cfg.rpcSecretFile}";
+          UMask = cfg.serviceUMask;
+        };
+      };
+    })
+  ];
 
   meta.maintainers = [ lib.maintainers.timhae ];
 }
