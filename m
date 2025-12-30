From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/redlib: Make into modular service
Date: Tue, 30 Dec 2025 18:47:00 +0000
Message-ID: <475372.patch.b45307bdcf55@nixpkgs.nixlore.dev>
In-Reply-To: <475372@nixpkgs.nixlore.dev>
References: <475372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475372/commits/b45307bdcf5510d246e5cc974e355d0db66f9aa7
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/documentation/modular-services.nix   |   1 +
 nixos/modules/services/misc/redlib.nix        | 140 ++++--------------
 pkgs/by-name/re/redlib/package.nix            |   8 +-
 pkgs/by-name/re/redlib/service.nix            | 140 ++++++++++++++++++
 4 files changed, 175 insertions(+), 114 deletions(-)
 create mode 100644 pkgs/by-name/re/redlib/service.nix

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 5e004d6a8332..22bf3217dca6 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -22,6 +22,7 @@ let
     options = {
       "<imports = [ pkgs.ghostunnel.services.default ]>" = fakeSubmodule pkgs.ghostunnel.services.default;
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
+      "<imports = [ pkgs.redlib.services.default ]>" = fakeSubmodule pkgs.redlib.services.default;
     };
   };
 in
diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
index e5e00adfd6f5..d92a9e593372 100644
--- a/nixos/modules/services/misc/redlib.nix
+++ b/nixos/modules/services/misc/redlib.nix
@@ -7,25 +7,15 @@
 
 let
   inherit (lib)
-    concatStringsSep
-    isBool
-    mapAttrs
+    mkAliasOptionModule
     mkEnableOption
     mkIf
     mkOption
-    mkPackageOption
     mkRenamedOptionModule
     types
     ;
 
   cfg = config.services.redlib;
-
-  args = concatStringsSep " " [
-    "--port ${toString cfg.port}"
-    "--address ${cfg.address}"
-  ];
-
-  boolToString' = b: if b then "on" else "off";
 in
 {
   imports = [
@@ -39,121 +29,47 @@ in
         "redlib"
       ]
     )
-  ];
+  ]
+  ++
+    map
+      (
+        opt:
+        mkAliasOptionModule
+          [
+            "services"
+            "redlib"
+            opt
+          ]
+          [
+            "system"
+            "services"
+            "redlib"
+            "redlib"
+            opt
+          ]
+      )
+      [
+        "package"
+        "address"
+        "port"
+        "settings"
+      ];
 
   options = {
     services.redlib = {
       enable = mkEnableOption "Private front-end for Reddit";
 
-      package = mkPackageOption pkgs "redlib" { };
-
-      address = mkOption {
-        default = "0.0.0.0";
-        example = "127.0.0.1";
-        type = types.str;
-        description = "The address to listen on";
-      };
-
-      port = mkOption {
-        default = 8080;
-        example = 8000;
-        type = types.port;
-        description = "The port to listen on";
-      };
-
       openFirewall = mkOption {
         type = types.bool;
         default = false;
         description = "Open ports in the firewall for the redlib web interface";
       };
-
-      settings = lib.mkOption {
-        type = lib.types.submodule {
-          freeformType =
-            with types;
-            attrsOf (
-              nullOr (oneOf [
-                bool
-                int
-                str
-              ])
-            );
-          options = { };
-        };
-        default = { };
-        description = ''
-          See [GitHub](https://github.com/redlib-org/redlib/tree/main?tab=readme-ov-file#configuration) for available settings.
-        '';
-      };
     };
   };
 
   config = mkIf cfg.enable {
-    systemd.packages = [ cfg.package ];
-    systemd.services.redlib = {
-      wantedBy = [ "default.target" ];
-      environment = mapAttrs (_: v: if isBool v then boolToString' v else toString v) cfg.settings;
-      serviceConfig = {
-        # Hardening
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateIPC = true;
-        PrivateTmp = true;
-        ProcSubset = "pid";
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        ProtectSystem = "full";
-        RemoveIPC = true;
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "~@mount"
-          "~@swap"
-          "~@resources"
-          "~@reboot"
-          "~@raw-io"
-          "~@obsolete"
-          "~@module"
-          "~@debug"
-          "~@cpu-emulation"
-          "~@clock"
-          "~@privileged"
-        ];
-        UMask = "0027";
-
-        ExecStart = [
-          ""
-          "${lib.getExe cfg.package} ${args}"
-        ];
-      }
-      // (
-        if (cfg.port < 1024) then
-          {
-            AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
-            CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
-          }
-        else
-          {
-            # A private user cannot have process capabilities on the host's user
-            # namespace and thus CAP_NET_BIND_SERVICE has no effect.
-            PrivateUsers = true;
-            CapabilityBoundingSet = false;
-          }
-      );
+    system.services.redlib = {
+      imports = [ pkgs.redlib.services.default ];
     };
 
     networking.firewall = mkIf cfg.openFirewall {
diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
index 0520efa884e9..ccc12719a3de 100644
--- a/pkgs/by-name/re/redlib/package.nix
+++ b/pkgs/by-name/re/redlib/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "redlib";
   version = "0.36.0-unstable-2025-12-16";
 
@@ -65,6 +65,10 @@ rustPlatform.buildRustPackage {
   };
 
   passthru = {
+    services.default = {
+      imports = [ ./service.nix ];
+      redlib.package = lib.mkDefault finalAttrs.finalPackage;
+    };
     tests = nixosTests.redlib;
     updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   };
@@ -79,4 +83,4 @@ rustPlatform.buildRustPackage {
       Guanran928
     ];
   };
-}
+})
diff --git a/pkgs/by-name/re/redlib/service.nix b/pkgs/by-name/re/redlib/service.nix
new file mode 100644
index 000000000000..000a95c79966
--- /dev/null
+++ b/pkgs/by-name/re/redlib/service.nix
@@ -0,0 +1,140 @@
+{
+  config,
+  options,
+  lib,
+  ...
+}:
+
+let
+  inherit (lib)
+    isBool
+    mapAttrs
+    mkOption
+    types
+    ;
+
+  cfg = config.redlib;
+
+  boolToString' = b: if b then "on" else "off";
+in
+{
+  _class = "service";
+
+  options = {
+    redlib = {
+      package = lib.options.mkModularPackageOption "redlib" { };
+
+      address = mkOption {
+        default = "0.0.0.0";
+        example = "127.0.0.1";
+        type = types.str;
+        description = "The address to listen on";
+      };
+
+      port = mkOption {
+        default = 8080;
+        example = 8000;
+        type = types.port;
+        description = "The port to listen on";
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType =
+            with types;
+            attrsOf (
+              nullOr (oneOf [
+                bool
+                int
+                str
+              ])
+            );
+          options = { };
+        };
+        default = { };
+        description = ''
+          See [GitHub](https://github.com/redlib-org/redlib/tree/main?tab=readme-ov-file#configuration) for available settings.
+        '';
+      };
+    };
+  };
+
+  config = {
+    process.argv = [
+      (lib.getExe cfg.package)
+      "--port"
+      (toString cfg.port)
+      "--address"
+      cfg.address
+    ];
+  }
+  // lib.optionalAttrs (options ? systemd) {
+    #systemd.packages = [ cfg.package ];
+    systemd.service = {
+      wantedBy = [ "default.target" ];
+      environment = mapAttrs (_: v: if isBool v then boolToString' v else toString v) cfg.settings;
+      serviceConfig = {
+        # Reset the ExecStart from the portable service interface
+        ExecStart = lib.mkBefore [ "" ];
+        # Hardening
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateIPC = true;
+        PrivateTmp = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "full";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "~@mount"
+          "~@swap"
+          "~@resources"
+          "~@reboot"
+          "~@raw-io"
+          "~@obsolete"
+          "~@module"
+          "~@debug"
+          "~@cpu-emulation"
+          "~@clock"
+          "~@privileged"
+        ];
+        UMask = "0027";
+      }
+      // (
+        if (cfg.port < 1024) then
+          {
+            AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+            CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+          }
+        else
+          {
+            # A private user cannot have process capabilities on the host's user
+            # namespace and thus CAP_NET_BIND_SERVICE has no effect.
+            PrivateUsers = true;
+            CapabilityBoundingSet = false;
+          }
+      );
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ Guanran928 ];
+  };
+}
