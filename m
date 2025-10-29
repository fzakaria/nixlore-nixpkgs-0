From: "hydrafog" <surfinwave@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/kloak: add module
Date: Wed, 29 Oct 2025 12:04:02 +0000
Message-ID: <456709.patch.8c645ae3b42b@nixpkgs.nixlore.dev>
In-Reply-To: <456709@nixpkgs.nixlore.dev>
References: <456709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456709/commits/8c645ae3b42bdf9c13171c1d8eca2ec8963018c9
X-GitHub-Login: hydrafog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/security/kloak.nix | 74 +++++++++++++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100755 nixos/modules/services/security/kloak.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 71159d209134..9c4bfd128383 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1473,6 +1473,7 @@
   ./services/security/intune.nix
   ./services/security/jitterentropy-rngd.nix
   ./services/security/kanidm.nix
+  ./services/security/kloak.nix
   ./services/security/munge.nix
   ./services/security/nginx-sso.nix
   ./services/security/oauth2-proxy-nginx.nix
diff --git a/nixos/modules/services/security/kloak.nix b/nixos/modules/services/security/kloak.nix
new file mode 100755
index 000000000000..ff27500ade81
--- /dev/null
+++ b/nixos/modules/services/security/kloak.nix
@@ -0,0 +1,74 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.kloak;
+in
+{
+  options.services.kloak = {
+    enable = lib.mkEnableOption "kloak, a keystroke-level online anonymization kernel";
+
+    package = lib.mkPackageOption pkgs "kloak" { };
+
+    extraArgs = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [ ];
+      example = lib.literalExpression ''
+        [
+          "--delay"
+          "100"
+          "--start-delay"
+          "500"
+        ]
+      '';
+      description = ''
+        Extra arguments passed to the kloak daemon.
+        Available options include:
+        - --delay: Maximum delay of released events in milliseconds (default: 100)
+        - --start-delay: Time to wait before startup in milliseconds (default: 500)
+        - --color: Virtual mouse cursor color in AARRGGBB format (default: ffff0000)
+        - --natural-scrolling: Enable natural scrolling (true|false, default: false)
+        - --esc-key-combo: Key combination to terminate kloak (default: KEY_RIGHTSHIFT,KEY_ESC)
+
+        See kloak --help for more details.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.kloak = {
+      description = "Kloak Keystroke-Level Online Anonymization Kernel";
+      documentation = [ "https://github.com/Whonix/kloak" ];
+      after = [ "local-fs.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = lib.escapeShellArgs ([ "${lib.getExe cfg.package}" ] ++ cfg.extraArgs);
+        Restart = "on-failure";
+        RestartSec = 2;
+
+        # Security hardening
+        User = "root";
+        CapabilityBoundingSet = [
+          "CAP_SYS_ADMIN"
+          "CAP_SYS_RAWIO"
+        ];
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        NoNewPrivileges = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictNamespaces = true;
+      };
+    };
+  };
+}
