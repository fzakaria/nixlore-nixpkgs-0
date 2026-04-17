From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/daed: init
Date: Fri, 17 Apr 2026 13:10:15 +0000
Message-ID: <510895.patch.f6fd2c8bfaf5@nixpkgs.nixlore.dev>
In-Reply-To: <510895@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895/commits/f6fd2c8bfaf5b7cfaf9be3be4b4a84a16110bbdf
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: bokicoder <1556588440@qq.com>
Assisted-by: Copilot:GPT-5.2-Codex
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/daed.nix    | 194 ++++++++++++++++++
 3 files changed, 197 insertions(+)
 create mode 100644 nixos/modules/services/networking/daed.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3fbd21ee4f1d..c2f0d344e05c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -30,6 +30,8 @@
 
 - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
 
+- [daed](https://github.com/daeuniverse/daed), a modern dashboard with dae, a high-performance transparent proxy solution based on eBPF. Available as [services.daed](#opt-services.daed.enable).
+
 - [Unpackerr](https://unpackerr.zip), extracts downloads for Radarr, Sonarr, Lidarr, Readarr, and/or a Watch folder. Available as [services.unpackerr](#opt-services.unpackerr.enable).
 
 - [Matrix Authentication Service](https://github.com/element-hq/matrix-authentication-service) is an OAuth2.0 and OpenID Connect provider for Matrix homeservers (such as Synapse). It replaces standard password authentication with modern OpenID Connect flows, and can delegate authentication to upstream OIDC providers. Available as [services.matrix-authentication-service](#opt-services.matrix-authentication-service.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 692b4462c928..a6b901e837b2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1176,6 +1176,7 @@
   ./services/networking/create_ap.nix
   ./services/networking/croc.nix
   ./services/networking/dae.nix
+  ./services/networking/daed.nix
   ./services/networking/dante.nix
   ./services/networking/ddclient.nix
   ./services/networking/ddns-updater.nix
diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
new file mode 100644
index 000000000000..b95c171a5d12
--- /dev/null
+++ b/nixos/modules/services/networking/daed.nix
@@ -0,0 +1,194 @@
+/*
+  SPDX-License-Identifier: ISC AND MIT
+
+  This file is licensed under the ISC License AND the MIT License.
+  It contains code derived from https://github.com/daeuniverse/flake.nix
+
+  --- ISC License ---
+  Copyright (c) 2023, daeuniverse
+
+  Permission to use, copy, modify, and/or distribute this software for any
+  purpose with or without fee is hereby granted, provided that the above
+  copyright notice and this permission notice appear in all copies.
+
+  THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
+  WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
+  MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
+  ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
+  WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
+  ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
+  OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
+
+  --- MIT License ---
+  Copyright (c) 2026 Nixpkgs/NixOS contributors
+
+  Licensed under the MIT License (the same license as the rest of Nixpkgs).
+  The full text of the MIT License can be found in the LICENSE file at the
+  root of this repository.
+*/
+
+{
+  config,
+  pkgs,
+  lib,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkOption
+    literalExpression
+    types
+    mkPackageOption
+    ;
+
+  cfg = config.services.daed;
+  inherit (cfg) assets;
+  genAssetsDrv =
+    paths:
+    pkgs.symlinkJoin {
+      name = "daed-assets";
+      inherit paths;
+    };
+in
+{
+  options.services.daed = {
+    enable = mkEnableOption "daed, a modern web dashboard with dae";
+
+    package = mkPackageOption pkgs "daed" { };
+
+    configDir = mkOption {
+      type = types.str;
+      default = "/etc/daed";
+      description = "The daed work directory.";
+    };
+
+    listen = mkOption {
+      type = types.str;
+      default = "127.0.0.1:2023";
+      description = "The daed listen address.";
+    };
+
+    assets = mkOption {
+      type = with types; listOf path;
+      default = with pkgs; [
+        v2ray-geoip
+        v2ray-domain-list-community
+      ];
+      defaultText = literalExpression "with pkgs; [ v2ray-geoip v2ray-domain-list-community ]";
+      description = "Assets required to run daed.";
+    };
+
+    assetsPath = mkOption {
+      type = types.str;
+      default = "${genAssetsDrv assets}/share/v2ray";
+      defaultText = literalExpression ''
+        "''${pkgs.symlinkJoin {
+          name = "daed-assets";
+          paths = config.services.daed.assets;
+        }}/share/v2ray"
+      '';
+      description = ''
+        The path which contains geolocation database.
+        This option will override `assets`.
+      '';
+    };
+
+    openFirewall = {
+      enable = mkEnableOption "opening `port` in the firewall";
+      port = mkOption {
+        type = types.port;
+        default = 12345;
+        description = ''
+          Port to be opened. Consist with `Transparent Proxy Port` in daed configuration.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+
+    networking = lib.mkIf cfg.openFirewall.enable {
+      firewall = {
+        allowedTCPPorts = [ cfg.openFirewall.port ];
+        allowedUDPPorts = [ cfg.openFirewall.port ];
+      };
+    };
+
+    systemd.services.daed = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = [
+          ""
+          (utils.escapeSystemdExecArgs [
+            (lib.getExe cfg.package)
+            "run"
+            "-c"
+            cfg.configDir
+            "-l"
+            cfg.listen
+          ])
+        ];
+        Environment = "DAE_LOCATION_ASSET=${cfg.assetsPath}";
+
+        # Hardening
+        NoNewPrivileges = true;
+        CapabilityBoundingSet = [
+          "CAP_BPF"
+          "CAP_NET_BIND_SERVICE"
+          "CAP_NET_ADMIN"
+          "CAP_SYS_ADMIN"
+        ];
+        PrivateTmp = "disconnected";
+        PrivateIPC = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        KeyringMode = "private";
+        ProtectHome = "read-only";
+        ProtectSystem = "strict";
+        ReadWritePaths = [ cfg.configDir ];
+        UMask = "0077";
+        ProtectControlGroups = true;
+        ProtectClock = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = [ "net" ];
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "~@aio"
+          "~@clock"
+          "~@cpu-emulation"
+          "~@debug"
+          "~@keyring"
+          "~@module"
+          "~@obsolete"
+          "~@pkey"
+          "~@raw-io"
+          "~@reboot"
+          "~@resources"
+          "~@sandbox"
+          "~@setuid"
+          "~@swap"
+        ];
+      };
+    };
+    systemd.tmpfiles.rules = [
+      "d ${cfg.configDir} 0750 root root - -"
+    ];
+  };
+  meta.maintainers = with lib.maintainers; [ ccicnce113424 ];
+}
