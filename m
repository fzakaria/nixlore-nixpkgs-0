From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lidarr: harden
Date: Fri, 24 Jul 2026 20:44:12 +0000
Message-ID: <545384.patch.cf1bf2d731b9@nixpkgs.nixlore.dev>
In-Reply-To: <545384@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384/commits/cf1bf2d731b913a2e6cad32707177658dfe1fd99
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/servarr/lidarr.nix  | 111 +++++++++++++++++-
 1 file changed, 107 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
index 09df550fb2cd..352845f725b5 100644
--- a/nixos/modules/services/misc/servarr/lidarr.nix
+++ b/nixos/modules/services/misc/servarr/lidarr.nix
@@ -48,14 +48,52 @@ in
           Group under which Lidarr runs.
         '';
       };
+
+      libraryPaths = lib.mkOption {
+        type = lib.types.listOf lib.types.path;
+        default = [ ];
+        example = [
+          "/media/music"
+          "/media/misc"
+        ];
+        description = ''
+          Absolute paths to bind-mount as mutable to the service.
+          These paths specified will be created and owned by the lidarr service {option}`user` and {option}`group`.
+          These paths must still be selected manually at initial start-up for library usage.
+
+          If additional paths are required for the service that are not owned by the lidarr user,
+          add them to {option}`config.systemd.services.lidarr.serviceConfig.BindReadOnlyPaths`
+          or {option}`config.systemd.services.lidarr.serviceConfig.BindPaths`.
+
+          Lidarr is ran inside a {manpage}`pivot_root(2)`, so any paths not bind-mounted will not be visible
+          to Lidarr.
+        '';
+      };
+
+      libraryPermissions = lib.mkOption {
+        type = lib.types.str;
+        default = "750";
+        example = "2755";
+        description = ''
+          Permissions to create the {option}`libraryPaths` with in octal format.
+        '';
+      };
     };
   };
 
   config = lib.mkIf cfg.enable {
-    systemd.tmpfiles.settings."10-lidarr".${cfg.dataDir}.d = {
-      inherit (cfg) user group;
-      mode = "0700";
-    };
+    systemd.tmpfiles.settings."10-lidarr" = {
+      ${cfg.dataDir}.d = {
+        inherit (cfg) user group;
+        mode = "0700";
+      };
+    }
+    // lib.genAttrs cfg.libraryPath (_: {
+      d = {
+        inherit (cfg) user group;
+        mode = cfg.libraryPermissions;
+      };
+    });
 
     systemd.services.lidarr = {
       description = "Lidarr";
@@ -70,6 +108,71 @@ in
         EnvironmentFile = cfg.environmentFiles;
         ExecStart = "${cfg.package}/bin/Lidarr -nobrowser -data='${cfg.dataDir}'";
         Restart = "on-failure";
+
+        # Hardening
+        RuntimeDirectory = "lidarr";
+        RootDirectory = "/run/lidarr"; # pivot_root to /run/lidarr
+        StateDirectory = "lidarr";
+        WorkingDirectory = cfg.dataDir;
+        ReadWritePaths = "";
+        BindPaths = [
+          cfg.dataDir
+        ]
+        ++ cfg.libraryPaths;
+
+        # Paths for TLS and DNS
+        BindReadOnlyPaths = [
+          builtins.storeDir
+          "/etc"
+        ]
+        ++ lib.optionals config.services.resolved.enable [
+          "/run/systemd/resolve/stub-resolv.conf"
+          "/run/systemd/resolve/resolv.conf"
+        ];
+
+        CapabilityBoundingSet = "";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        SystemCallFilter = [
+          "@system-service"
+          "@chown"
+          "chmod"
+          "fchmod"
+          "fchmodat"
+          "fchmodat2"
+          "~@privileged"
+        ];
+        UMask = "0007";
+
+        SystemCallArchitectures = "native";
+        ProtectSystem = "strict"; # Mount all as r/o
+        ProtectProc = "invisible";
+
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateMounts = true;
+        PrivateDevices = true;
+        PrivateIPC = true;
+        PrivatePIDs = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectHome = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectHostname = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroup = true;
+        RemoveIPC = true;
+        RestrictRealtime = true;
+        RestrictNamespaces = true;
+
+        # Networking
+        SocketBindDeny = "any";
+        SocketBindAllow = "tcp:${toString cfg.settings.server.port}"; # Only allow binding the specified port
+        SystemCallErrorNumber = "EPERM";
       };
     };
 
