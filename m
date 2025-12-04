From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chromium: implement chromium browser/prefs via options
Date: Thu, 04 Dec 2025 16:46:30 +0000
Message-ID: <467869.patch.49aa15408440@nixpkgs.nixlore.dev>
In-Reply-To: <467869@nixpkgs.nixlore.dev>
References: <467869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467869/commits/49aa15408440e31cff290a80462cd3356d7daf2c
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/chromium.nix | 235 +++++++---------------------
 1 file changed, 60 insertions(+), 175 deletions(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 2d2aefd421ce..2b93762d8d4a 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -8,195 +8,80 @@
 let
   cfg = config.programs.chromium;
 
-  defaultProfile = lib.filterAttrs (k: v: v != null) {
-    HomepageLocation = cfg.homepageLocation;
-    DefaultSearchProviderEnabled = cfg.defaultSearchProviderEnabled;
-    DefaultSearchProviderSearchURL = cfg.defaultSearchProviderSearchURL;
-    DefaultSearchProviderSuggestURL = cfg.defaultSearchProviderSuggestURL;
+  defaultProfile = lib.filterAttrs (_: v: v != null) {
     ExtensionInstallForcelist = cfg.extensions;
   };
-in
-
-{
-  ###### interface
-
-  options = {
-    programs.chromium = {
-      enable = lib.mkEnableOption "policies for chromium based browsers like Chromium, Google Chrome or Brave";
-
-      enablePlasmaBrowserIntegration = lib.mkEnableOption "Native Messaging Host for Plasma Browser Integration";
 
-      plasmaBrowserIntegrationPackage = lib.mkPackageOption pkgs [
-        "kdePackages"
-        "plasma-browser-integration"
-      ] { };
+  chromiumEtcConfig = {
+    # Plasma integration
+    "chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
+      lib.mkIf (cfg.enablePlasmaBrowserIntegration)
+        {
+          source = "${cfg.plasmaBrowserIntegrationPackage}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";
+        };
+
+    # Managed policy files
+    "chromium/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+      text = builtins.toJSON defaultProfile;
+    };
 
-      extensions = lib.mkOption {
-        type = with lib.types; nullOr (listOf str);
-        description = ''
-          List of chromium extensions to install.
-          For list of plugins ids see id in url of extensions on
-          [chrome web store](https://chrome.google.com/webstore/category/extensions)
-          page. To install a chromium extension not included in the chrome web
-          store, append to the extension id a semicolon ";" followed by a URL
-          pointing to an Update Manifest XML file. See
-          [ExtensionInstallForcelist](https://cloud.google.com/docs/chrome-enterprise/policies/?policy=ExtensionInstallForcelist)
-          for additional details.
-        '';
-        default = null;
-        example = lib.literalExpression ''
-          [
-            "chlffgpmiacpedhhbkiomidkjlcfhogd" # pushbullet
-            "mbniclmhobmnbdlbpiphghaielnnpgdp" # lightshot
-            "gcbommkclmclpchllfjekcdonpmejbdp" # https everywhere
-            "cjpalhdlnbpafiamejdnhcphjbkeiagm" # ublock origin
-          ]
-        '';
-      };
+    "chromium/policies/managed/extra.json" = lib.mkIf (cfg.policies != { }) {
+      text = builtins.toJSON cfg.policies;
+    };
 
-      homepageLocation = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        description = "Chromium default homepage";
-        default = null;
-        example = "https://nixos.org";
-      };
+    # First-run preferences
+    "chromium/initial_preferences" = lib.mkIf (cfg.initialPrefs != { }) {
+      text = builtins.toJSON cfg.initialPrefs;
+    };
+  };
+in
+{
+  options.programs.chromium = {
+    enable = lib.mkEnableOption "Enable Chromium browser";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.chromium;
+      description = "Chromium browser package to install.";
+      defaultText = lib.literalExpression "pkgs.chromium";
+    };
 
-      defaultSearchProviderEnabled = lib.mkOption {
-        type = lib.types.nullOr lib.types.bool;
-        description = "Enable the default search provider.";
-        default = null;
-        example = true;
-      };
+    enablePlasmaBrowserIntegration = lib.mkEnableOption "Native Messaging Host for Plasma Browser Integration";
 
-      defaultSearchProviderSearchURL = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        description = "Chromium default search provider url.";
-        default = null;
-        example = "https://encrypted.google.com/search?q={searchTerms}&{google:RLZ}{google:originalQueryForSuggestion}{google:assistedQueryStats}{google:searchFieldtrialParameter}{google:searchClient}{google:sourceId}{google:instantExtendedEnabledParameter}ie={inputEncoding}";
-      };
+    plasmaBrowserIntegrationPackage = lib.mkPackageOption pkgs [
+      "kdePackages"
+      "plasma-browser-integration"
+    ] { };
 
-      defaultSearchProviderSuggestURL = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        description = "Chromium default search provider url for suggestions.";
-        default = null;
-        example = "https://encrypted.google.com/complete/search?output=chrome&q={searchTerms}";
-      };
-
-      extraOpts = lib.mkOption {
-        type = lib.types.attrs;
-        description = ''
-          Extra chromium policy options. These settings are locked and the user cannot change them in the browser later.
-          A list of available policies
-          can be found in the Chrome Enterprise documentation:
-          <https://cloud.google.com/docs/chrome-enterprise/policies/>
-          Make sure the selected policy is supported on Linux and your browser version.
-        '';
-        default = { };
-        example = lib.literalExpression ''
-          {
-            "BrowserSignin" = 0;
-            "SyncDisabled" = true;
-            "PasswordManagerEnabled" = false;
-            "SpellcheckEnabled" = true;
-            "SpellcheckLanguage" = [
-              "de"
-              "en-US"
-            ];
-          }
-        '';
-      };
+    extensions = lib.mkOption {
+      type = with lib.types; nullOr (listOf str);
+      default = null;
+      description = ''
+        Chromium extension force-install list.
+        Extension IDs come from Chrome Web Store URLs.
+      '';
+    };
 
-      extraOptsRecommended = lib.mkOption {
-        type = lib.types.attrs;
-        description = ''
-          Extra chromium policy options in recommended. These are default settings. The user can change them in the browser later if they want to.
-          A list of available policies
-          can be found in the Chrome Enterprise documentation:
-          <https://cloud.google.com/docs/chrome-enterprise/policies/>
-          Make sure the selected policy is supported on Linux and your browser version.
-        '';
-        default = { };
-        example = lib.literalExpression ''
-          {
-            "BrowserSignin" = 0;
-            "SyncDisabled" = true;
-            "PasswordManagerEnabled" = false;
-            "SpellcheckEnabled" = true;
-            "SpellcheckLanguage" = [
-              "de"
-              "en-US"
-            ];
-          }
-        '';
-      };
+    initialPrefs = lib.mkOption {
+      type = lib.types.attrs;
+      default = { };
+      description = "Initial (first-run) Chromium preferences.";
+    };
 
-      initialPrefs = lib.mkOption {
-        type = lib.types.attrs;
-        description = ''
-          Initial preferences are used to configure the browser for the first run.
-          Unlike {option}`programs.chromium.extraOpts`, initialPrefs can be changed by users in the browser settings.
-          More information can be found in the Chromium documentation:
-          <https://www.chromium.org/administrators/configuring-other-preferences/>
-        '';
-        default = { };
-        example = lib.literalExpression ''
-          {
-            "first_run_tabs" = [
-              "https://nixos.org/"
-            ];
-          }
-        '';
+    policies = lib.mkOption {
+      type = lib.types.attrs;
+      default = { };
+      description = "Browser-specific policy tree (Chromium only).";
+      example = {
+        SyncDisabled = true;
       };
     };
   };
 
-  ###### implementation
-
-  config = {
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
+  config = lib.mkIf cfg.enable {
+    environment = {
+      etc = chromiumEtcConfig;
+      systemPackages = [ cfg.package ];
     };
   };
 }
