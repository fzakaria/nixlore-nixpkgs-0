From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programs.chromium: add nativeMessagingHosts.packages
Date: Thu, 01 Oct 2026 14:00:34 +0000
Message-ID: <569037.patch.b4b59b23cee9@nixpkgs.nixlore.dev>
In-Reply-To: <569037@nixpkgs.nixlore.dev>
References: <569037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569037/commits/b4b59b23cee90a7a55a51da69a93e51695935d46
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/browserpass.nix        |  15 ++-
 nixos/modules/programs/chromium.nix           | 119 +++++++++++-------
 .../gnome/gnome-browser-connector.nix         |  13 +-
 3 files changed, 88 insertions(+), 59 deletions(-)

diff --git a/nixos/modules/programs/browserpass.nix b/nixos/modules/programs/browserpass.nix
index 7053117e914c..8567c7c3181c 100644
--- a/nixos/modules/programs/browserpass.nix
+++ b/nixos/modules/programs/browserpass.nix
@@ -10,6 +10,19 @@
   options.programs.browserpass.enable = lib.mkEnableOption "Browserpass native messaging host";
 
   config = lib.mkIf config.programs.browserpass.enable {
+    # chromium and chrome native messaging hosts
+    programs.chromium.nativeMessagingHosts.packages = [
+      (
+        let
+          host = "${pkgs.browserpass}/lib/browserpass/hosts/chromium/com.github.browserpass.native.json";
+        in
+        pkgs.linkFarm "browserpass-chromium-native-messaging-host" {
+          "etc/chromium/native-messaging-hosts/com.github.browserpass.native.json" = host;
+          "etc/opt/chrome/native-messaging-hosts/com.github.browserpass.native.json" = host;
+        }
+      )
+    ];
+
     environment.etc =
       let
         appId = "com.github.browserpass.native.json";
@@ -17,11 +30,9 @@
       in
       {
         # chromium
-        "chromium/native-messaging-hosts/${appId}".source = source "hosts/chromium";
         "chromium/policies/managed/${appId}".source = source "policies/chromium";
 
         # chrome
-        "opt/chrome/native-messaging-hosts/${appId}".source = source "hosts/chromium";
         "opt/chrome/policies/managed/${appId}".source = source "policies/chromium";
 
         # vivaldi
diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 2d2aefd421ce..04871d5890b6 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -8,6 +8,25 @@
 let
   cfg = config.programs.chromium;
 
+  nativeMessagingHostsPackages =
+    cfg.nativeMessagingHosts.packages
+    ++ lib.optionals (cfg.enable && cfg.enablePlasmaBrowserIntegration) [
+      cfg.plasmaBrowserIntegrationPackage
+    ];
+
+  nativeMessagingHosts = pkgs.buildEnv {
+    name = "chromium-native-messaging-hosts";
+    paths = nativeMessagingHostsPackages;
+    pathsToLink = [
+      "/etc/chromium/native-messaging-hosts"
+      "/etc/opt/chrome/native-messaging-hosts"
+    ];
+    postBuild = ''
+      mkdir -p $out/etc/chromium/native-messaging-hosts \
+        $out/etc/opt/chrome/native-messaging-hosts
+    '';
+  };
+
   defaultProfile = lib.filterAttrs (k: v: v != null) {
     HomepageLocation = cfg.homepageLocation;
     DefaultSearchProviderEnabled = cfg.defaultSearchProviderEnabled;
@@ -147,56 +166,66 @@ in
           }
         '';
       };
+      nativeMessagingHosts.packages = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = [ ];
+        description = ''
+          Additional packages containing native messaging hosts that should be made available to Chromium extensions.
+
+          Host manifests are taken from `etc/chromium/native-messaging-hosts` (Chromium)
+          and `etc/opt/chrome/native-messaging-hosts` (Google Chrome) in each package.
+        '';
+      };
     };
   };
 
   ###### implementation
 
   config = {
-    environment.etc = lib.mkIf cfg.enable {
-      # for chromium
-      "chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
-        lib.mkIf cfg.enablePlasmaBrowserIntegration
-          {
-            source = "${cfg.plasmaBrowserIntegrationPackage}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";
-          };
-      "chromium/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
-        text = builtins.toJSON defaultProfile;
-      };
-      "chromium/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
-        text = builtins.toJSON cfg.extraOpts;
-      };
-      "chromium/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
-        text = builtins.toJSON cfg.extraOptsRecommended;
-      };
-      "chromium/initial_preferences" = lib.mkIf (cfg.initialPrefs != { }) {
-        text = builtins.toJSON cfg.initialPrefs;
-      };
-      # for google-chrome https://www.chromium.org/administrators/linux-quick-start
-      "opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
-        lib.mkIf cfg.enablePlasmaBrowserIntegration
-          {
-            source = "${cfg.plasmaBrowserIntegrationPackage}/etc/opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json";
-          };
-      "opt/chrome/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
-        text = builtins.toJSON defaultProfile;
-      };
-      "opt/chrome/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
-        text = builtins.toJSON cfg.extraOpts;
-      };
-      "opt/chrome/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
-        text = builtins.toJSON cfg.extraOptsRecommended;
-      };
-      # for brave
-      "brave/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
-        text = builtins.toJSON defaultProfile;
-      };
-      "brave/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
-        text = builtins.toJSON cfg.extraOpts;
-      };
-      "brave/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
-        text = builtins.toJSON cfg.extraOptsRecommended;
-      };
-    };
+    environment.etc = lib.mkMerge [
+      # Not gated on cfg.enable, so that other modules can register hosts via
+      # programs.chromium.nativeMessagingHosts.packages without enabling policies.
+      (lib.mkIf (nativeMessagingHostsPackages != [ ]) {
+        # for chromium
+        "chromium/native-messaging-hosts".source =
+          "${nativeMessagingHosts}/etc/chromium/native-messaging-hosts";
+        # for google-chrome https://www.chromium.org/administrators/linux-quick-start
+        "opt/chrome/native-messaging-hosts".source =
+          "${nativeMessagingHosts}/etc/opt/chrome/native-messaging-hosts";
+      })
+      (lib.mkIf cfg.enable {
+        "chromium/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+          text = builtins.toJSON defaultProfile;
+        };
+        "chromium/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
+          text = builtins.toJSON cfg.extraOpts;
+        };
+        "chromium/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
+          text = builtins.toJSON cfg.extraOptsRecommended;
+        };
+        "chromium/initial_preferences" = lib.mkIf (cfg.initialPrefs != { }) {
+          text = builtins.toJSON cfg.initialPrefs;
+        };
+        "opt/chrome/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+          text = builtins.toJSON defaultProfile;
+        };
+        "opt/chrome/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
+          text = builtins.toJSON cfg.extraOpts;
+        };
+        "opt/chrome/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
+          text = builtins.toJSON cfg.extraOptsRecommended;
+        };
+        # for brave
+        "brave/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+          text = builtins.toJSON defaultProfile;
+        };
+        "brave/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
+          text = builtins.toJSON cfg.extraOpts;
+        };
+        "brave/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
+          text = builtins.toJSON cfg.extraOptsRecommended;
+        };
+      })
+    ];
   };
 }
diff --git a/nixos/modules/services/desktops/gnome/gnome-browser-connector.nix b/nixos/modules/services/desktops/gnome/gnome-browser-connector.nix
index 30bb7375cb20..f4faa2ec05c5 100644
--- a/nixos/modules/services/desktops/gnome/gnome-browser-connector.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-browser-connector.nix
@@ -26,22 +26,11 @@ in
   };
 
   config = mkIf config.services.gnome.gnome-browser-connector.enable {
-    environment.etc = {
-      "chromium/native-messaging-hosts/org.gnome.browser_connector.json".source =
-        "${pkgs.gnome-browser-connector}/etc/chromium/native-messaging-hosts/org.gnome.browser_connector.json";
-      "opt/chrome/native-messaging-hosts/org.gnome.browser_connector.json".source =
-        "${pkgs.gnome-browser-connector}/etc/opt/chrome/native-messaging-hosts/org.gnome.browser_connector.json";
-      # Legacy paths.
-      "chromium/native-messaging-hosts/org.gnome.chrome_gnome_shell.json".source =
-        "${pkgs.gnome-browser-connector}/etc/chromium/native-messaging-hosts/org.gnome.chrome_gnome_shell.json";
-      "opt/chrome/native-messaging-hosts/org.gnome.chrome_gnome_shell.json".source =
-        "${pkgs.gnome-browser-connector}/etc/opt/chrome/native-messaging-hosts/org.gnome.chrome_gnome_shell.json";
-    };
-
     environment.systemPackages = [ pkgs.gnome-browser-connector ];
 
     services.dbus.packages = [ pkgs.gnome-browser-connector ];
 
+    programs.chromium.nativeMessagingHosts.packages = [ pkgs.gnome-browser-connector ];
     programs.firefox.nativeMessagingHosts.packages = [ pkgs.gnome-browser-connector ];
   };
 }
