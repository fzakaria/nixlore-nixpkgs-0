From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] journald-notify-nu: init at 0.1.0
Date: Mon, 28 Jul 2025 14:07:12 +0000
Message-ID: <429102.patch.da636e2ca988@nixpkgs.nixlore.dev>
In-Reply-To: <429102@nixpkgs.nixlore.dev>
References: <429102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429102/commits/da636e2ca9885f31251b5e1311e29f06723aa392
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 .../jo/journald-notify-nu/nixos-module.nix    | 84 +++++++++++++++++++
 .../by-name/jo/journald-notify-nu/package.nix | 81 ++++++++++++++++++
 2 files changed, 165 insertions(+)
 create mode 100644 pkgs/by-name/jo/journald-notify-nu/nixos-module.nix
 create mode 100644 pkgs/by-name/jo/journald-notify-nu/package.nix

diff --git a/pkgs/by-name/jo/journald-notify-nu/nixos-module.nix b/pkgs/by-name/jo/journald-notify-nu/nixos-module.nix
new file mode 100644
index 000000000000..77f4509bd0e1
--- /dev/null
+++ b/pkgs/by-name/jo/journald-notify-nu/nixos-module.nix
@@ -0,0 +1,84 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.journald-notify-nu;
+in {
+  options.services.journald-notify-nu = {
+    enable = mkEnableOption "journald-notify-nu service for converting systemd journal entries to desktop notifications";
+
+    package = mkPackageOption pkgs "journald-notify-nu" { };
+
+    user = mkOption {
+      type = types.str;
+      default = "journald-notify";
+      description = "User account under which journald-notify-nu runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "journald-notify";
+      description = "Group under which journald-notify-nu runs.";
+    };
+
+    settings = mkOption {
+      type = types.attrs;
+      default = { };
+      description = "Configuration for journald-notify-nu.";
+      example = {
+        filters = {
+          priority = "warning";
+          units = [ "sshd.service" "systemd-logind.service" ];
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users.${cfg.user} = {
+      group = cfg.group;
+      isSystemUser = true;
+      description = "journald-notify-nu service user";
+    };
+
+    users.groups.${cfg.group} = { };
+
+    systemd.services.journald-notify-nu = {
+      description = "Journal to desktop notification service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "systemd-journald.service" ];
+      requires = [ "systemd-journald.service" ];
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${cfg.package}/bin/journald-notify-nu";
+        Restart = "always";
+        RestartSec = 5;
+        
+        # Security settings
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        
+        # Journal access
+        SupplementaryGroups = [ "systemd-journal" ];
+      };
+
+      environment = {
+        # Pass configuration as environment variables if needed
+      } // (optionalAttrs (cfg.settings != { }) {
+        JOURNALD_NOTIFY_CONFIG = builtins.toJSON cfg.settings;
+      });
+    };
+  };
+}
\ No newline at end of file
diff --git a/pkgs/by-name/jo/journald-notify-nu/package.nix b/pkgs/by-name/jo/journald-notify-nu/package.nix
new file mode 100644
index 000000000000..8eb2bfb3ff84
--- /dev/null
+++ b/pkgs/by-name/jo/journald-notify-nu/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nushell,
+  makeWrapper,
+  libnotify,
+  systemd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "journald-notify-nu";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "wvhulle";
+    repo = "journald-notify-nu";
+    rev = "6d8356a040c4406caf253925fc0cc24e82af0963";
+    hash = "sha256-aUn5nnPZq06Q11MxUsGw6076vGDmIW2PPMf9u1x+F8s=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = [ nushell ];
+
+  buildInputs = [
+    libnotify
+    systemd
+  ];
+
+  installPhase = ''
+        runHook preInstall
+
+        # Install the nushell module
+        mkdir -p $out/share/journald-notify-nu
+        cp mod.nu $out/share/journald-notify-nu/
+
+        # Install NixOS module
+        mkdir -p $out/share/nixos/modules
+        cp ${./nixos-module.nix} $out/share/nixos/modules/journald-notify-nu.nix
+
+        # Create wrapper scripts for command-line usage
+        mkdir -p $out/bin
+
+        # Main monitoring script
+        cat > $out/bin/journald-notify-nu << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod main"
+    EOF
+        chmod +x $out/bin/journald-notify-nu
+
+        # Custom monitoring script
+        cat > $out/bin/journald-notify-monitor << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod start-monitoring \$1"
+    EOF
+        chmod +x $out/bin/journald-notify-monitor
+
+        # Test notification script
+        cat > $out/bin/journald-notify-test << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod test-notification"
+    EOF
+        chmod +x $out/bin/journald-notify-test
+
+        runHook postInstall
+  '';
+
+  passthru = {
+    nixosModules.journald-notify-nu = import "${placeholder "out"}/share/nixos/modules/journald-notify-nu.nix";
+  };
+
+  meta = {
+    description = "A nushell package for converting systemd journal entries to desktop notifications";
+    homepage = "https://github.com/wvhulle/journald-notify-nu";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.wvhulle ];
+    platforms = lib.platforms.linux;
+    mainProgram = "journald-notify-nu";
+  };
+}
