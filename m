From: "ZHANG Yuntian" <yt@radxa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/unittcms: init
Date: Fri, 27 Feb 2026 08:36:57 +0000
Message-ID: <494637.patch.c3bd9b69cb36@nixpkgs.nixlore.dev>
In-Reply-To: <494637@nixpkgs.nixlore.dev>
References: <494637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494637/commits/c3bd9b69cb36d961c67c86df937404bb5e66c595
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md         |   2 +
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/web-apps/unittcms.nix | 145 +++++++++++++++++++
 3 files changed, 148 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/unittcms.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index d84a0645a234..7f318c4499d9 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -195,6 +195,8 @@
 
 - Added `dell-bios-fan-control` package and service.
 
+- Added `unittcms` package and service, which is an open source test case management system designed for self-hosted use.
+
 - `openrgb` was updated to 1.0rc2, which now uses Plugin API version 4.
   Some existing OpenRGB plugins may be incompatible or require updates.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5903916b62a7..56b0a1f317f9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1765,6 +1765,7 @@
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/tuliprox.nix
   ./services/web-apps/umami.nix
+  ./services/web-apps/unittcms.nix
   ./services/web-apps/vikunja.nix
   ./services/web-apps/wakapi.nix
   ./services/web-apps/weblate.nix
diff --git a/nixos/modules/services/web-apps/unittcms.nix b/nixos/modules/services/web-apps/unittcms.nix
new file mode 100644
index 000000000000..b0f4dc4b027e
--- /dev/null
+++ b/nixos/modules/services/web-apps/unittcms.nix
@@ -0,0 +1,145 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.unittcms;
+  # we have to override the setting here, because it gets baked into the web app.
+  unittcms = cfg.package.override { defaultBackendOrigin = cfg.apiEndpoint; };
+in
+{
+  options = {
+    services.unittcms = {
+      enable = lib.mkEnableOption ''
+        Open source test case management system designed for self-hosted use.
+
+        Due to modern browser security policies (CORS), a reverse proxy is
+        required for this service to work correctly.
+
+        Example nginx reverse proxy configuration:
+        ```
+        {
+          services.nginx = {
+            enable = true;
+            virtualHosts."''${config.services.unittcms.hostname}".locations = {
+              # The frontend will bind to hostname, which may not resolve to 127.0.0.1
+              "/".proxyPass = "http://''${config.services.unittcms.hostname}:''${toString config.services.unittcms.frontendPort}/";
+              # Backend address must have the trailing slash to rewrite correctly
+              "/api/".proxyPass = "http://127.0.0.1:''${toString config.services.unittcms.backendPort}/";
+            };
+          };
+        }
+        ```
+      '';
+
+      package = lib.mkPackageOption pkgs "unittcms" { };
+
+      backendPort = lib.mkOption {
+        type = lib.types.port;
+        default = 8001;
+        example = 8001;
+        description = ''
+          The port under which the backend service should be accessible.
+
+          You should reverse proxy this port from localhost to the `apiEndpoint`.
+        '';
+      };
+
+      frontendPort = lib.mkOption {
+        type = lib.types.port;
+        default = 8000;
+        example = 8000;
+        description = ''
+          The port under which the frontend service should be accessible.
+
+          You should reverse proxy this port from localhost to the `hostname`.
+        '';
+      };
+
+      hostname = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        example = "test.example.org";
+        description = ''
+          The hostname under which the service should be accessible.
+
+          Frontend will use this name for redirection, so it must match your
+          reverse proxy's domain name.
+        '';
+      };
+
+      apiEndpoint = lib.mkOption {
+        type = lib.types.str;
+        default = "/api";
+        example = "/api";
+        description = ''
+          The path under which the backend API is accessible from the browser.
+          This can be a relative path, which must be routeable under the `hostname`,
+          or a full URL, which must have CORS policies configured to be accessible.
+        '';
+      };
+
+      secretKeyFile = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/unittcms/secret_key";
+        example = "/var/lib/unittcms/secret_key";
+        description = ''
+          A file containing the secret key for token generation.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services = {
+      unittcms-backend = {
+        wantedBy = [ "multi-user.target" ];
+        description = "Open source test case management system: Backend";
+        after = [ "network.target" ];
+        path = with pkgs; [
+          bash # used by sequelize
+        ];
+        environment = {
+          PORT = toString cfg.backendPort;
+          FRONTEND_ORIGIN = cfg.hostname;
+        };
+        preStart = ''
+          ${lib.getExe' unittcms "unittcms-sequelize"} db:migrate
+        '';
+        serviceConfig = {
+          LoadCredential = [
+            "secretKey:${cfg.secretKeyFile}"
+          ];
+          DynamicUser = true;
+          StateDirectory = "unittcms";
+          WorkingDirectory = "/var/lib/unittcms";
+        };
+        script = ''
+          set -eou pipefail
+
+          export SECRET_KEY
+          SECRET_KEY="$(<"$CREDENTIALS_DIRECTORY/secretKey")"
+          ${lib.getExe' unittcms "unittcms-backend"}
+        '';
+      };
+
+      unittcms-frontend = {
+        wantedBy = [ "multi-user.target" ];
+        description = "Open source test case management system: Frontend";
+        after = [ "network.target" ];
+        environment = {
+          HOSTNAME = cfg.hostname;
+          PORT = toString cfg.frontendPort;
+        };
+        serviceConfig = {
+          ExecStart = "${lib.getExe' unittcms "unittcms-frontend"}";
+          DynamicUser = true;
+          CacheDirectory = "unittcms";
+        };
+      };
+    };
+  };
+  meta.maintainers = with lib.maintainers; [ RadxaYuntian ];
+}
