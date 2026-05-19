From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mozhi: init
Date: Tue, 19 May 2026 09:13:49 +0000
Message-ID: <521879.patch.57d5123a8351@nixpkgs.nixlore.dev>
In-Reply-To: <521879@nixpkgs.nixlore.dev>
References: <521879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521879/commits/57d5123a8351aedeedfe3ecf7292c11454d92b88
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/mozhi.nix     | 141 ++++++++++++++++++
 3 files changed, 144 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/mozhi.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 2396dcef6fa3..7e0816456dd6 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -28,6 +28,8 @@
 
 - [LibreChat](https://www.librechat.ai/), open-source self-hostable ChatGPT clone with Agents and RAG APIs. Available as [services.librechat](#opt-services.librechat.enable).
 
+- [Mozhi](https://codeberg.org/aryak/mozhi), an alternative translation frontend forked from SimplyTranslate. Available as [services.mozhi](#opt-services.mozhi.enable).
+
 - [nohang](https://github.com/hakavlad/nohang), a daemon for Linux that prevents out of memory (OOM) situations from affecting system responsiveness. Available as [services.nohang](#opt-services.nohang.enable)
 
 - [DankMaterialShell](https://danklinux.com), a complete desktop shell for Wayland compositors built with Quickshell. Available as [programs.dms-shell](#opt-programs.dms-shell.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8211bb7ebc24..7a5e2d99d9eb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1692,6 +1692,7 @@
   ./services/web-apps/monica.nix
   ./services/web-apps/moodle.nix
   ./services/web-apps/movim.nix
+  ./services/web-apps/mozhi.nix
   ./services/web-apps/netbox.nix
   ./services/web-apps/nextcloud-notify_push.nix
   ./services/web-apps/nextcloud-whiteboard-server.nix
diff --git a/nixos/modules/services/web-apps/mozhi.nix b/nixos/modules/services/web-apps/mozhi.nix
new file mode 100644
index 000000000000..4fc87a90ccad
--- /dev/null
+++ b/nixos/modules/services/web-apps/mozhi.nix
@@ -0,0 +1,141 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.mozhi;
+
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    types
+    mkIf
+    ;
+
+  engines = [
+    "google"
+    "reverso"
+    "deepl"
+    "libretranslate"
+    "yandex"
+    "mymemory"
+    "duckduckgo"
+  ];
+in
+{
+  options.services.mozhi = {
+    enable = mkEnableOption "the Mozhi alternative translation frontend";
+    package = mkPackageOption pkgs "mozhi" { };
+
+    openFirewall = mkEnableOption "" // {
+      description = "Whether to open the defined port in the firewall for the frontend.";
+    };
+
+    host = mkOption {
+      type = with types; nullOr str;
+      default = null;
+      description = "The host to listen on. If null, defaults to listening on all interfaces.";
+      example = "127.0.0.1";
+    };
+
+    port = mkOption {
+      type = with types; nullOr types.port;
+      default = 3000;
+      description = "The port to listen on for this instance.";
+    };
+
+    libreTranslateURL = mkOption {
+      type = with types; nullOr str;
+      default = null;
+      description = "The URL of LibreTranslate to use for querying an external instance.";
+      example = "https://lt.psf.lt";
+    };
+
+    preferAutoDetect = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to prefer autodetection instead of specified/default source language for this instance.";
+      example = true;
+    };
+
+    sourceLang = mkOption {
+      type = with types; nullOr str;
+      default = null;
+      description = "The default source language to use when translating from. If null, defaults to autodetect (or first available language in engines which don't support it).";
+      example = "en";
+    };
+
+    targetLang = mkOption {
+      type = with types; nullOr str;
+      default = null;
+      description = "The default target language to use when translating to. If null, defaults to English.";
+      example = "de";
+    };
+
+    defaultEngine = mkOption {
+      type = with types; nullOr (types.enum engines);
+      default = null;
+      description = "The default engine to use on this instance. If not null, it must be enabled in the enabledEngines option.";
+      example = "libretranslate";
+    };
+
+    enabledEngines = mkOption {
+      type = types.listOf (types.enum engines);
+      default = engines;
+      description = "The list of engines to enable on this instance.";
+      example = [
+        "libretranslate"
+        "duckduckgo"
+      ];
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.enabledEngines != [ ];
+        message = "At least one engine must be enabled.";
+      }
+      {
+        assertion = cfg.defaultEngine == null || lib.elem cfg.defaultEngine cfg.enabledEngines;
+        message = "The specified default engine must be listed in enabledEngines.";
+      }
+    ];
+
+    systemd.services.mozhi = {
+      description = "Mozhi alternative translation frontend service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        MOZHI_HOST = mkIf (cfg.host != null) cfg.host;
+        MOZHI_PORT = toString cfg.port;
+        MOZHI_LIBRETRANSLATE_URL = mkIf (cfg.libreTranslateURL != null) cfg.libreTranslateURL;
+        MOZHI_DEFAULT_PREFER_AUTODETECT = toString cfg.preferAutoDetect;
+        MOZHI_DEFAULT_SOURCE_LANG = mkIf (cfg.sourceLang != null) cfg.sourceLang;
+        MOZHI_DEFAULT_TARGET_LANG = mkIf (cfg.targetLang != null) cfg.targetLang;
+        MOZHI_DEFAULT_ENGINE = mkIf (cfg.defaultEngine != null) cfg.defaultEngine;
+      }
+      // lib.listToAttrs (
+        map (engine: {
+          name = "MOZHI_${lib.toUpper engine}_ENABLED";
+          value = "true";
+        }) cfg.enabledEngines
+      );
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} serve";
+        Restart = "always";
+        RestartSec = 10;
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = [ lib.maintainers.ryand56 ];
+}
