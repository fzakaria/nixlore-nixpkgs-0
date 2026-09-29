From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luker: init at 2.10.0
Date: Tue, 29 Sep 2026 06:08:08 +0000
Message-ID: <568127.patch.842ac7e4291c@nixpkgs.nixlore.dev>
In-Reply-To: <568127@nixpkgs.nixlore.dev>
References: <568127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568127/commits/842ac7e4291c8e55fb51f3823bf4077bedb2dadb
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/web-apps/luker.nix | 251 ++++++++++++++++++++++
 pkgs/by-name/lu/luker/package.nix         |  58 +++++
 3 files changed, 310 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/luker.nix
 create mode 100644 pkgs/by-name/lu/luker/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 141722e2e2d7..68d8b5f9116b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1777,6 +1777,7 @@
   ./services/web-apps/linkding.nix
   ./services/web-apps/linkwarden.nix
   ./services/web-apps/lubelogger.nix
+  ./services/web-apps/luker.nix
   ./services/web-apps/mainsail.nix
   ./services/web-apps/mastodon.nix
   ./services/web-apps/matomo.nix
diff --git a/nixos/modules/services/web-apps/luker.nix b/nixos/modules/services/web-apps/luker.nix
new file mode 100644
index 000000000000..da14a34a03b7
--- /dev/null
+++ b/nixos/modules/services/web-apps/luker.nix
@@ -0,0 +1,251 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.luker;
+  defaultUser = "luker";
+  defaultGroup = "luker";
+in
+{
+  meta.maintainers = [ lib.maintainers.MCSeekeri ];
+
+  options = {
+    services.luker = {
+      enable = lib.mkEnableOption "luker";
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = defaultUser;
+        description = ''
+          User account under which the web-application run.
+        '';
+      };
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = defaultGroup;
+        description = ''
+          Group account under which the web-application run.
+        '';
+      };
+
+      package = lib.mkPackageOption pkgs "luker" { };
+
+      configFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Path to the Luker configuration file.
+        '';
+      };
+
+      plugins = lib.mkOption {
+        type = lib.types.attrsOf lib.types.path;
+        default = { };
+        example = lib.literalExpression ''
+          {
+            my-plugin = pkgs.fetchFromGitHub {
+              owner = "example";
+              repo = "luker-plugin";
+              rev = "v1.0.0";
+              hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+            };
+          }
+        '';
+        description = "Server plugins, keyed by directory name.";
+      };
+
+      extensions = lib.mkOption {
+        type = lib.types.attrsOf lib.types.path;
+        default = { };
+        example = lib.literalExpression ''
+          {
+            my-extension = pkgs.fetchFromGitHub {
+              owner = "example";
+              repo = "luker-extension";
+              rev = "v1.0.0";
+              hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+            };
+          }
+        '';
+        description = "Third-party extensions, keyed by directory name.";
+      };
+
+      port = lib.mkOption {
+        type = lib.types.nullOr lib.types.port;
+        default = null;
+        example = 8000;
+        description = ''
+          Port on which Luker will listen.
+        '';
+      };
+
+      listenAddressIPv4 = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "127.0.0.1";
+        description = ''
+          Specific IPv4 address to listen to.
+        '';
+      };
+
+      listenAddressIPv6 = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "::1";
+        description = ''
+          Specific IPv6 address to listen to.
+        '';
+      };
+
+      listen = lib.mkOption {
+        type = lib.types.nullOr lib.types.bool;
+        default = null;
+        example = true;
+        description = ''
+          Whether to listen on all network interfaces.
+        '';
+      };
+
+      whitelist = lib.mkOption {
+        type = lib.types.nullOr lib.types.bool;
+        default = null;
+        example = true;
+        description = ''
+          Enables whitelist mode.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !config.services.sillytavern.enable;
+        message = "services.luker cannot be used together with services.sillytavern.";
+      }
+    ];
+
+    systemd.services.luker = {
+      description = "Luker";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [ pkgs.gitMinimal ]; # required by luker's extension manager
+      environment = {
+        XDG_DATA_HOME = "%S";
+        LUKER_DISABLEUPDATECHECK = "true";
+      };
+      serviceConfig = {
+        Type = "simple";
+        ExecStart =
+          let
+            f = x: name: lib.optional (x != null) "--${name}=${toString x}";
+          in
+          lib.concatStringsSep " " (
+            [ "${lib.getExe cfg.package}" ]
+            ++ f cfg.port "port"
+            ++ f cfg.listen "listen"
+            ++ f cfg.listenAddressIPv4 "listenAddressIPv4"
+            ++ f cfg.listenAddressIPv6 "listenAddressIPv6"
+            ++ f cfg.whitelist "whitelist"
+          );
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "always";
+        StateDirectory = "Luker";
+        StateDirectoryMode = "0700";
+        BindReadOnlyPaths = [
+          "/var/lib/Luker/scaffold:${cfg.package}/lib/node_modules/@funnycups/luker/default/scaffold"
+        ];
+        CapabilityBoundingSet = [ "" ];
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        UMask = "0077";
+      };
+    };
+
+    users.users.${cfg.user} = lib.mkIf (cfg.user == defaultUser) {
+      description = "luker service user";
+      isSystemUser = true;
+      inherit (cfg) group;
+    };
+
+    users.groups.${cfg.group} = lib.mkIf (cfg.group == defaultGroup) { };
+
+    systemd.tmpfiles.settings.luker = {
+      "/var/lib/Luker".d = {
+        mode = "0700";
+        inherit (cfg) user group;
+      };
+      "/var/lib/Luker/scaffold".d = {
+        mode = "0700";
+        inherit (cfg) user group;
+      };
+    }
+    // lib.optionalAttrs (cfg.configFile != null) {
+      "/var/lib/Luker/config.yaml"."L+" = {
+        mode = "0600";
+        argument = toString cfg.configFile;
+        inherit (cfg) user group;
+      };
+    }
+    // lib.optionalAttrs (cfg.plugins != { }) {
+      "/var/lib/Luker/plugins".d = {
+        mode = "0700";
+        inherit (cfg) user group;
+      };
+    }
+    // lib.optionalAttrs (cfg.extensions != { }) {
+      "/var/lib/Luker/extensions/third-party".d = {
+        mode = "0700";
+        inherit (cfg) user group;
+      };
+    }
+    // lib.mapAttrs' (
+      name: src:
+      lib.nameValuePair "/var/lib/Luker/plugins/${name}" {
+        "L+" = {
+          argument = toString src;
+          inherit (cfg) user group;
+        };
+      }
+    ) cfg.plugins
+    // lib.mapAttrs' (
+      name: src:
+      lib.nameValuePair "/var/lib/Luker/extensions/third-party/${name}" {
+        "L+" = {
+          argument = toString src;
+          inherit (cfg) user group;
+        };
+      }
+    ) cfg.extensions;
+  };
+}
diff --git a/pkgs/by-name/lu/luker/package.nix b/pkgs/by-name/lu/luker/package.nix
new file mode 100644
index 000000000000..c16d3bfc6ff8
--- /dev/null
+++ b/pkgs/by-name/lu/luker/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "luker";
+  version = "2.10.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "funnycups";
+    repo = "Luker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VYmoNhZTM1ALqy/Ah3m0d1B/BE3068iI2R8yAN7+MrE=";
+  };
+
+  npmDepsHash = "sha256-aVpA4TyQXNIvyqtl9mgz8M8gABaE8LG86F3M6GhOSaI=";
+
+  npmFlags = [
+    "--no-audit"
+    "--no-fund"
+  ];
+  npmInstallFlags = [ "--omit=dev" ];
+
+  env.NODE_ENV = "production";
+
+  postPatch = ''
+    rm .npmrc
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    node ./docker/build-lib.js
+
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/node_modules/@funnycups/luker/{backups,public/scripts/extensions/third-party}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SillyTavern fork focused on customizable AI chat interfaces";
+    homepage = "https://github.com/funnycups/Luker";
+    changelog = "https://github.com/funnycups/Luker/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/funnycups/Luker/releases";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "luker";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    maintainers = with lib.maintainers; [ MCSeekeri ];
+  };
+})
