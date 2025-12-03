From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/firefox: make variant librewolf
Date: Wed, 03 Dec 2025 08:06:46 +0000
Message-ID: <467398.patch.9085e0f99a45@nixpkgs.nixlore.dev>
In-Reply-To: <467398@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398/commits/9085e0f99a45c6f9d402e1a986f87f2f31fae27b
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox has several patched versions, some of them like librewolf use
different configuration paths, but can be configured in a similar way.
Additionally we may want to have both variant arround.

- add a function to create the common base
- add a module for librewolf
- add module argument to tests
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/programs/firefox.nix            | 332 ------------------
 nixos/modules/programs/firefox/default.nix    | 317 +++++++++++++++++
 nixos/modules/programs/firefox/firefox.nix    |  49 +++
 nixos/modules/programs/firefox/librewolf.nix  |  24 ++
 nixos/tests/all-tests.nix                     |   5 +
 nixos/tests/firefox.nix                       |   3 +-
 8 files changed, 400 insertions(+), 334 deletions(-)
 delete mode 100644 nixos/modules/programs/firefox.nix
 create mode 100644 nixos/modules/programs/firefox/default.nix
 create mode 100644 nixos/modules/programs/firefox/firefox.nix
 create mode 100644 nixos/modules/programs/firefox/librewolf.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 246dcbd560e6..163b0d23f34a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -98,6 +98,8 @@
 
 - [OpenSearch Dashboards](https://opensearch.org/platform/opensearch-dashboards/), a powerful, open-source visualization tool that you can use to explore, analyze, and understand your data in real time. Available as [services.opensearch-dashboards](#opt-services.opensearch-dashboards.enable).
 
+- [librewolf](https://librewolf.net/), a module with the same functionality as `programs.firefox`. Available as `programs.librewolf`.
+
 - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
 
 - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7d7eed6a7293..76bb8370360f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -218,7 +218,7 @@
   ./programs/extra-container.nix
   ./programs/fcast-receiver.nix
   ./programs/feedbackd.nix
-  ./programs/firefox.nix
+  ./programs/firefox/default.nix
   ./programs/firejail.nix
   ./programs/fish.nix
   ./programs/flashprog.nix
diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
deleted file mode 100644
index 243231e51470..000000000000
--- a/nixos/modules/programs/firefox.nix
+++ /dev/null
@@ -1,332 +0,0 @@
-{
-  pkgs,
-  config,
-  lib,
-  ...
-}:
-
-let
-  cfg = config.programs.firefox;
-
-  policyFormat = pkgs.formats.json { };
-
-  organisationInfo = ''
-    When this option is in use, Firefox will inform you that "your browser
-    is managed by your organisation". That message appears because NixOS
-    installs what you have declared here such that it cannot be overridden
-    through the user interface. It does not mean that someone else has been
-    given control of your browser, unless of course they also control your
-    NixOS configuration.
-  '';
-in
-{
-  imports =
-    lib.mapAttrsToList
-      (
-        name: pkg:
-        lib.mkRemovedOptionModule [
-          "programs"
-          "firefox"
-          "nativeMessagingHosts"
-          name
-        ] "Use `programs.firefox.nativeMessagingHosts.packages = [ pkgs.${pkg} ]` instead"
-      )
-      {
-        browserpass = "browserpass";
-        bukubrow = "bukubrow";
-        euwebid = "web-eid-app";
-        ff2mpv = "ff2mpv";
-        fxCast = "fx-cast-bridge";
-        gsconnect = "gnomeExtensions.gsconnect";
-        jabref = "jabref";
-        passff = "passff-host";
-        tridactyl = "tridactyl-native";
-        ugetIntegrator = "uget-integrator";
-      };
-
-  options.programs.firefox = {
-    enable = lib.mkEnableOption "the Firefox web browser";
-
-    package = lib.mkOption {
-      type = lib.types.package;
-      default = pkgs.firefox;
-      description = "Firefox package to use.";
-      defaultText = lib.literalExpression "pkgs.firefox";
-      relatedPackages = [
-        "firefox"
-        "firefox-bin"
-        "firefox-esr"
-      ];
-    };
-
-    finalPackage = lib.mkOption {
-      type = lib.types.package;
-      visible = false;
-      readOnly = true;
-      description = "Resulting customized Firefox package.";
-    };
-
-    wrapperConfig = lib.mkOption {
-      type = lib.types.attrs;
-      default = { };
-      description = "Arguments to pass to Firefox wrapper";
-    };
-
-    policies = lib.mkOption {
-      type = policyFormat.type;
-      default = { };
-      description = ''
-        Group policies to install.
-
-        See [Mozilla's documentation](https://mozilla.github.io/policy-templates/)
-        for a list of available options.
-
-        This can be used to install extensions declaratively! Check out the
-        documentation of the `ExtensionSettings` policy for details.
-
-        ${organisationInfo}
-      '';
-    };
-
-    preferences = lib.mkOption {
-      type =
-        with lib.types;
-        attrsOf (oneOf [
-          bool
-          int
-          str
-        ]);
-      default = { };
-      description = ''
-        Preferences to set from `about:config`.
-
-        Some of these might be able to be configured more ergonomically
-        using policies.
-
-        See [here](https://mozilla.github.io/policy-templates/#preferences) for allowed preferences.
-
-        ${organisationInfo}
-      '';
-      example = lib.literalExpression ''
-        {
-          "browser.tabs.tabmanager.enabled" = false;
-        }
-      '';
-    };
-
-    preferencesStatus = lib.mkOption {
-      type = lib.types.enum [
-        "default"
-        "locked"
-        "user"
-        "clear"
-      ];
-      default = "locked";
-      description = ''
-        The status of `firefox.preferences`.
-
-        `status` can assume the following values:
-        - `"default"`: Preferences appear as default.
-        - `"locked"`: Preferences appear as default and can't be changed.
-        - `"user"`: Preferences appear as changed.
-        - `"clear"`: Value has no effect. Resets to factory defaults on each startup.
-      '';
-    };
-
-    languagePacks = lib.mkOption {
-      # Available languages can be found in https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/
-      type = lib.types.listOf (
-        lib.types.enum [
-          "ach"
-          "af"
-          "an"
-          "ar"
-          "ast"
-          "az"
-          "be"
-          "bg"
-          "bn"
-          "br"
-          "bs"
-          "ca-valencia"
-          "ca"
-          "cak"
-          "cs"
-          "cy"
-          "da"
-          "de"
-          "dsb"
-          "el"
-          "en-CA"
-          "en-GB"
-          "en-US"
-          "eo"
-          "es-AR"
-          "es-CL"
-          "es-ES"
-          "es-MX"
-          "et"
-          "eu"
-          "fa"
-          "ff"
-          "fi"
-          "fr"
-          "fur"
-          "fy-NL"
-          "ga-IE"
-          "gd"
-          "gl"
-          "gn"
-          "gu-IN"
-          "he"
-          "hi-IN"
-          "hr"
-          "hsb"
-          "hu"
-          "hy-AM"
-          "ia"
-          "id"
-          "is"
-          "it"
-          "ja"
-          "ka"
-          "kab"
-          "kk"
-          "km"
-          "kn"
-          "ko"
-          "lij"
-          "lt"
-          "lv"
-          "mk"
-          "mr"
-          "ms"
-          "my"
-          "nb-NO"
-          "ne-NP"
-          "nl"
-          "nn-NO"
-          "oc"
-          "pa-IN"
-          "pl"
-          "pt-BR"
-          "pt-PT"
-          "rm"
-          "ro"
-          "ru"
-          "sat"
-          "sc"
-          "sco"
-          "si"
-          "sk"
-          "skr"
-          "sl"
-          "son"
-          "sq"
-          "sr"
-          "sv-SE"
-          "szl"
-          "ta"
-          "te"
-          "tg"
-          "th"
-          "tl"
-          "tr"
-          "trs"
-          "uk"
-          "ur"
-          "uz"
-          "vi"
-          "xh"
-          "zh-CN"
-          "zh-TW"
-        ]
-      );
-      default = [ ];
-      description = ''
-        The language packs to install.
-      '';
-    };
-
-    autoConfig = lib.mkOption {
-      type = lib.types.lines;
-      default = "";
-      description = ''
-        AutoConfig files can be used to set and lock preferences that are not covered
-        by the policies.json for Mac and Linux. This method can be used to automatically
-        change user preferences or prevent the end user from modifying specific
-        preferences by locking them. More info can be found in <https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig>.
-      '';
-    };
-
-    autoConfigFiles = lib.mkOption {
-      type = with lib.types; listOf path;
-      default = [ ];
-      description = ''
-        AutoConfig files can be used to set and lock preferences that are not covered
-        by the policies.json for Mac and Linux. This method can be used to automatically
-        change user preferences or prevent the end user from modifying specific
-        preferences by locking them. More info can be found in <https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig>.
-
-        Files are concatenated and autoConfig is appended.
-      '';
-    };
-
-    nativeMessagingHosts.packages = lib.mkOption {
-      type = lib.types.listOf lib.types.package;
-      default = [ ];
-      description = ''
-        Additional packages containing native messaging hosts that should be made available to Firefox extensions.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [
-      cfg.finalPackage
-    ];
-
-    environment.etc =
-      let
-        policiesJSON = policyFormat.generate "firefox-policies.json" { inherit (cfg) policies; };
-      in
-      lib.mkIf (cfg.policies != { }) {
-        "firefox/policies/policies.json".source = "${policiesJSON}";
-      };
-
-    # Preferences are converted into a policy
-    programs.firefox = {
-      policies = {
-        DisableAppUpdate = true;
-        Preferences = (
-          builtins.mapAttrs (_: value: {
-            Value = value;
-            Status = cfg.preferencesStatus;
-          }) cfg.preferences
-        );
-        ExtensionSettings = builtins.listToAttrs (
-          map (
-            lang:
-            lib.attrsets.nameValuePair "langpack-${lang}@firefox.mozilla.org" {
-              installation_mode = "normal_installed";
-              install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
-            }
-          ) cfg.languagePacks
-        );
-      };
-
-      finalPackage = cfg.package.override (old: {
-        extraPrefsFiles =
-          (old.extraPrefsFiles or [ ])
-          ++ cfg.autoConfigFiles
-          ++ [ (pkgs.writeText "firefox-autoconfig.js" cfg.autoConfig) ];
-        nativeMessagingHosts = (old.nativeMessagingHosts or [ ]) ++ cfg.nativeMessagingHosts.packages;
-        cfg = (old.cfg or { }) // cfg.wrapperConfig;
-      });
-    };
-  };
-
-  meta.maintainers = with lib.maintainers; [
-    linsui
-  ];
-}
diff --git a/nixos/modules/programs/firefox/default.nix b/nixos/modules/programs/firefox/default.nix
new file mode 100644
index 000000000000..aec6a3209e10
--- /dev/null
+++ b/nixos/modules/programs/firefox/default.nix
@@ -0,0 +1,317 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  mkFirefoxBaseModule =
+    {
+      variant,
+      prettyName,
+      defaultPackage,
+      relatedPackages ? [ ],
+    }:
+    let
+      cfg = config.programs."${variant}";
+
+      policyFormat = pkgs.formats.json { };
+
+      organisationInfo = ''
+        When this option is in use, ${prettyName} will inform you that "your browser
+        is managed by your organisation". That message appears because NixOS
+        installs what you have declared here such that it cannot be overridden
+        through the user interface. It does not mean that someone else has been
+        given control of your browser, unless of course they also control your
+        NixOS configuration.
+      '';
+    in
+    {
+      options.programs."${variant}" = {
+        enable = lib.mkEnableOption "the ${prettyName} web browser";
+
+        package = lib.mkOption {
+          type = lib.types.package;
+          default = defaultPackage;
+          description = "${prettyName} package to use.";
+          defaultText = lib.literalExpression "pkgs.${variant}";
+          inherit relatedPackages;
+        };
+
+        finalPackage = lib.mkOption {
+          type = lib.types.package;
+          visible = false;
+          readOnly = true;
+          description = "Resulting customized ${prettyName} package.";
+        };
+
+        wrapperConfig = lib.mkOption {
+          type = lib.types.attrs;
+          default = { };
+          description = "Arguments to pass to ${prettyName} wrapper";
+        };
+
+        policies = lib.mkOption {
+          type = policyFormat.type;
+          default = { };
+          description = ''
+            Group policies to install.
+
+            See [Mozilla's documentation](https://mozilla.github.io/policy-templates/)
+            for a list of available options.
+
+            This can be used to install extensions declaratively! Check out the
+            documentation of the `ExtensionSettings` policy for details.
+
+            ${organisationInfo}
+          '';
+        };
+
+        preferences = lib.mkOption {
+          type =
+            with lib.types;
+            attrsOf (oneOf [
+              bool
+              int
+              str
+            ]);
+          default = { };
+          description = ''
+            Preferences to set from `about:config`.
+
+            Some of these might be able to be configured more ergonomically
+            using policies.
+
+            See [here](https://mozilla.github.io/policy-templates/#preferences) for allowed preferences.
+
+            ${organisationInfo}
+          '';
+          example = lib.literalExpression ''
+            {
+              "browser.tabs.tabmanager.enabled" = false;
+            }
+          '';
+        };
+
+        preferencesStatus = lib.mkOption {
+          type = lib.types.enum [
+            "default"
+            "locked"
+            "user"
+            "clear"
+          ];
+          default = "locked";
+          description = ''
+            The status of `${variant}.preferences`.
+
+            `status` can assume the following values:
+            - `"default"`: Preferences appear as default.
+            - `"locked"`: Preferences appear as default and can't be changed.
+            - `"user"`: Preferences appear as changed.
+            - `"clear"`: Value has no effect. Resets to factory defaults on each startup.
+          '';
+        };
+
+        languagePacks = lib.mkOption {
+          # Available languages can be found in https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/
+          type = lib.types.listOf (
+            lib.types.enum [
+              "ach"
+              "af"
+              "an"
+              "ar"
+              "ast"
+              "az"
+              "be"
+              "bg"
+              "bn"
+              "br"
+              "bs"
+              "ca-valencia"
+              "ca"
+              "cak"
+              "cs"
+              "cy"
+              "da"
+              "de"
+              "dsb"
+              "el"
+              "en-CA"
+              "en-GB"
+              "en-US"
+              "eo"
+              "es-AR"
+              "es-CL"
+              "es-ES"
+              "es-MX"
+              "et"
+              "eu"
+              "fa"
+              "ff"
+              "fi"
+              "fr"
+              "fur"
+              "fy-NL"
+              "ga-IE"
+              "gd"
+              "gl"
+              "gn"
+              "gu-IN"
+              "he"
+              "hi-IN"
+              "hr"
+              "hsb"
+              "hu"
+              "hy-AM"
+              "ia"
+              "id"
+              "is"
+              "it"
+              "ja"
+              "ka"
+              "kab"
+              "kk"
+              "km"
+              "kn"
+              "ko"
+              "lij"
+              "lt"
+              "lv"
+              "mk"
+              "mr"
+              "ms"
+              "my"
+              "nb-NO"
+              "ne-NP"
+              "nl"
+              "nn-NO"
+              "oc"
+              "pa-IN"
+              "pl"
+              "pt-BR"
+              "pt-PT"
+              "rm"
+              "ro"
+              "ru"
+              "sat"
+              "sc"
+              "sco"
+              "si"
+              "sk"
+              "skr"
+              "sl"
+              "son"
+              "sq"
+              "sr"
+              "sv-SE"
+              "szl"
+              "ta"
+              "te"
+              "tg"
+              "th"
+              "tl"
+              "tr"
+              "trs"
+              "uk"
+              "ur"
+              "uz"
+              "vi"
+              "xh"
+              "zh-CN"
+              "zh-TW"
+            ]
+          );
+          default = [ ];
+          description = ''
+            The language packs to install.
+          '';
+        };
+
+        autoConfig = lib.mkOption {
+          type = lib.types.lines;
+          default = "";
+          description = ''
+            AutoConfig files can be used to set and lock preferences that are not covered
+            by the policies.json for Mac and Linux. This method can be used to automatically
+            change user preferences or prevent the end user from modifying specific
+            preferences by locking them. More info can be found in <https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig>.
+          '';
+        };
+
+        autoConfigFiles = lib.mkOption {
+          type = with lib.types; listOf path;
+          default = [ ];
+          description = ''
+            AutoConfig files can be used to set and lock preferences that are not covered
+            by the policies.json for Mac and Linux. This method can be used to automatically
+            change user preferences or prevent the end user from modifying specific
+            preferences by locking them. More info can be found in <https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig>.
+
+            Files are concatenated and autoConfig is appended.
+          '';
+        };
+
+        nativeMessagingHosts.packages = lib.mkOption {
+          type = lib.types.listOf lib.types.package;
+          default = [ ];
+          description = ''
+            Additional packages containing native messaging hosts that should be made available to ${prettyName} extensions.
+          '';
+        };
+      };
+
+      config = lib.mkIf cfg.enable {
+        environment.systemPackages = [
+          cfg.finalPackage
+        ];
+
+        environment.etc =
+          let
+            policiesJSON = policyFormat.generate "${variant}-policies.json" { inherit (cfg) policies; };
+          in
+          lib.mkIf (cfg.policies != { }) {
+            "${variant}/policies/policies.json".source = "${policiesJSON}";
+          };
+
+        # Preferences are converted into a policy
+        programs.${variant} = {
+          policies = {
+            DisableAppUpdate = true;
+            Preferences = (
+              builtins.mapAttrs (_: value: {
+                Value = value;
+                Status = cfg.preferencesStatus;
+              }) cfg.preferences
+            );
+            ExtensionSettings = builtins.listToAttrs (
+              map (
+                lang:
+                lib.attrsets.nameValuePair "langpack-${lang}@firefox.mozilla.org" {
+                  installation_mode = "normal_installed";
+                  install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
+                }
+              ) cfg.languagePacks
+            );
+          };
+          finalPackage = cfg.package.override (old: {
+            extraPrefsFiles =
+              (old.extraPrefsFiles or [ ])
+              ++ cfg.autoConfigFiles
+              ++ [ (pkgs.writeText "${variant}-autoconfig.js" cfg.autoConfig) ];
+            nativeMessagingHosts = (old.nativeMessagingHosts or [ ]) ++ cfg.nativeMessagingHosts.packages;
+            cfg = (old.cfg or { }) // cfg.wrapperConfig;
+          });
+        };
+      };
+    };
+in
+{
+  imports = [
+    (import ./firefox.nix mkFirefoxBaseModule)
+    (import ./librewolf.nix mkFirefoxBaseModule)
+  ];
+
+  meta.maintainers = with lib.maintainers; [
+    linsui
+  ];
+}
diff --git a/nixos/modules/programs/firefox/firefox.nix b/nixos/modules/programs/firefox/firefox.nix
new file mode 100644
index 000000000000..50d98e710ff8
--- /dev/null
+++ b/nixos/modules/programs/firefox/firefox.nix
@@ -0,0 +1,49 @@
+mkFirefoxBaseModule:
+{
+  lib,
+  pkgs,
+  ...
+}:
+let
+  baseModule = mkFirefoxBaseModule {
+    variant = "firefox";
+    prettyName = "Firefox";
+    defaultPackage = pkgs.firefox;
+    relatedPackages = [
+      "firefox"
+      "firefox-bin"
+      "firefox-esr"
+    ];
+  };
+in
+{
+  imports =
+    lib.mapAttrsToList
+      (
+        name: pkg:
+        lib.mkRemovedOptionModule [
+          "programs"
+          "firefox"
+          "nativeMessagingHosts"
+          name
+        ] "Use `programs.firefox.nativeMessagingHosts.packages = [ pkgs.${pkg} ]` instead"
+      )
+      {
+        browserpass = "browserpass";
+        bukubrow = "bukubrow";
+        euwebid = "web-eid-app";
+        ff2mpv = "ff2mpv";
+        fxCast = "fx-cast-bridge";
+        gsconnect = "gnomeExtensions.gsconnect";
+        jabref = "jabref";
+        passff = "passff-host";
+        tridactyl = "tridactyl-native";
+        ugetIntegrator = "uget-integrator";
+      };
+
+  inherit (baseModule) config options;
+
+  meta.maintainers = with lib.maintainers; [
+    linsui
+  ];
+}
diff --git a/nixos/modules/programs/firefox/librewolf.nix b/nixos/modules/programs/firefox/librewolf.nix
new file mode 100644
index 000000000000..ff42a867ad50
--- /dev/null
+++ b/nixos/modules/programs/firefox/librewolf.nix
@@ -0,0 +1,24 @@
+mkFirefoxBaseModule:
+{
+  lib,
+  pkgs,
+  ...
+}:
+let
+  baseModule = mkFirefoxBaseModule {
+    variant = "librewolf";
+    prettyName = "Librewolf";
+    defaultPackage = pkgs.librewolf;
+    relatedPackages = [
+      "librewolf"
+      "librewolf-bin"
+    ];
+  };
+in
+{
+  inherit (baseModule) config options;
+
+  meta.maintainers = with lib.maintainers; [
+    mBornand
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4e04d0703ac6..5717df965eb6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -650,19 +650,23 @@ in
   firefox = runTest {
     imports = [ ./firefox.nix ];
     _module.args.firefoxPackage = pkgs.firefox;
+    _module.args.firefoxModule = "firefox";
   };
   firefox-devedition = runTest {
     imports = [ ./firefox.nix ];
     _module.args.firefoxPackage = pkgs.firefox-devedition;
+    _module.args.firefoxModule = "firefox";
   };
   firefox-esr = runTest {
     # used in `tested` job
     imports = [ ./firefox.nix ];
     _module.args.firefoxPackage = pkgs.firefox-esr;
+    _module.args.firefoxModule = "firefox";
   };
   firefox-esr-153 = runTest {
     imports = [ ./firefox.nix ];
     _module.args.firefoxPackage = pkgs.firefox-esr-153;
+    _module.args.firefoxModule = "firefox";
   };
   firefox-syncserver = discoverTests (import ./firefox-syncserver.nix);
   firefox_decrypt = runTest ./firefox_decrypt.nix;
@@ -1034,6 +1038,7 @@ in
   librewolf = runTest {
     imports = [ ./firefox.nix ];
     _module.args.firefoxPackage = pkgs.librewolf;
+    _module.args.firefoxModule = "librewolf";
   };
   libuiohook = runTest ./libuiohook.nix;
   libvirtd = runTest ./libvirtd.nix;
diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 44aa0734ca14..13d5d5c7c3db 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -2,6 +2,7 @@
   lib,
   pkgs,
   firefoxPackage,
+  firefoxModule,
   ...
 }:
 {
@@ -18,7 +19,7 @@
       imports = [ ./common/x11.nix ];
       environment.systemPackages = [ pkgs.xdotool ];
 
-      programs.firefox = {
+      programs.${firefoxModule} = {
         enable = true;
         preferences."media.autoplay.default" = 0;
         package = firefoxPackage;
