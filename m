From: "Luana" <luana@luana.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/catask: init module
Date: Fri, 23 Jan 2026 20:35:09 +0000
Message-ID: <483167.patch.28e075150e18@nixpkgs.nixlore.dev>
In-Reply-To: <483167@nixpkgs.nixlore.dev>
References: <483167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483167/commits/28e075150e182feb3243ecc08221b02dbe326b50
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md          |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../web-apps/catask/config.example.json       | 116 +++++++++
 .../services/web-apps/catask/default.nix      | 235 ++++++++++++++++++
 4 files changed, 354 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/catask/config.example.json
 create mode 100644 nixos/modules/services/web-apps/catask/default.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index b3a9039d0e12..59c7fb9f4664 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -175,3 +175,5 @@
 ### Additions and Improvements {#sec-nixpkgs-release-26.05-lib-additions-improvements}
 
 - The builder `php.buildComposerProject2` for PHP applications has been improved for better reliability and stability.
+
+- Added `catask`, a web app for questions and answers
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f2bb57ebcfeb..70e71d5d3e7a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1588,6 +1588,7 @@
   ./services/web-apps/c2fmzq-server.nix
   ./services/web-apps/calibre-web.nix
   ./services/web-apps/castopod.nix
+  ./services/web-apps/catask
   ./services/web-apps/changedetection-io.nix
   ./services/web-apps/chhoto-url.nix
   ./services/web-apps/cloudlog.nix
diff --git a/nixos/modules/services/web-apps/catask/config.example.json b/nixos/modules/services/web-apps/catask/config.example.json
new file mode 100644
index 000000000000..0b4092bc2c4c
--- /dev/null
+++ b/nixos/modules/services/web-apps/catask/config.example.json
@@ -0,0 +1,116 @@
+{
+    "instance": {
+        "title": "CatAsk",
+        "description": "Ask me something!",
+        "image": "/static/icons/favicon/android-chrome-512x512.png",
+        "fullBaseUrl": "https://catask.localhost",
+        "rules": "Be kind!"
+    },
+    "accessibility": {
+        "font": "default",
+        "userway": {
+            "enabled": false,
+            "account": ""
+        }
+    },
+    "languages": {
+        "default": "en_US",
+        "allowChanging": true
+    },
+    "style": {
+        "accentLight": "#7c50bb",
+        "accentDark": "#9162dc",
+        "bgLight": "#ffffff",
+        "bgDark": "#202020",
+        "navStyle": "pills",
+        "tintColors": false,
+        "infoBoxLayout": "row",
+        "homepageLayout": "catask",
+        "navIcons": true,
+        "navIconsOnly": false,
+        "customCss": "",
+        "useCustomCss": false,
+        "overrideBaseStyles": false,
+        "overrideCatAskStyles": false,
+        "cardStyle": "compact"
+    },
+    "antispam": {
+        "type": "basic",
+        "enabled": true,
+        "recaptcha": {
+            "sitekey": "",
+            "secretkey": ""
+        },
+        "turnstile": {
+            "sitekey": "",
+            "secretkey": ""
+        },
+        "frc": {
+            "sitekey": "",
+            "apikey": ""
+        }
+    },
+    "ntfy": {
+        "enabled": false,
+        "host": "https://ntfy.sh",
+        "user": "",
+        "pass": "",
+        "topic": ""
+    },
+    "crosspost": {
+        "fediverse": {
+            "enabled": false,
+            "instance": "",
+            "client": {
+                "id": "",
+                "secret": ""
+            },
+            "token": "",
+            "visibility": "public",
+            "cw": "",
+            "isMisskey": false,
+            "loggedIn": false,
+            "accountInfo": {
+                "display_name": "",
+                "name": "",
+                "avatar_url": ""
+            }
+        },
+        "bluesky": {
+            "enabled": false,
+            "handle": "",
+            "appPassword": ""
+        }
+    },
+    "comments": {
+        "enabled": true,
+        "style": "default"
+    },
+    "plugins": {
+        "enabled": false
+    },
+    "sentry": {
+        "report_level": "0"
+    },
+    "oauth": {
+        "providers_configured": 0,
+        "google": { "client_id": "", "client_secret": "" },
+        "mastodon": { "client_id": "", "client_secret": "", "domain": "mastodon.social", "app_created": false },
+        "github": { "client_id": "", "client_secret": "" },
+        "gitlab": { "client_id": "", "client_secret": "", "domain": "gitlab.com" },
+        "discord": { "client_id": "", "client_secret": "" },
+        "gitea": { "domain": "codeberg.org", "client_id": "", "client_secret": "" }
+    },
+    "themeStoreUrl": "https://themes.catask.org",
+    "username": "",
+    "trimContentAfter": "150",
+    "charLimit": "512",
+    "anonName": "Anonymous",
+    "lockInbox": false,
+    "allowAnonQuestions": true,
+    "showQuestionCount": true,
+    "noDeleteConfirm": false,
+    "fediVerificationUrl": "",
+    "analyticsEnabled": false,
+    "setupCompleted": true
+}
diff --git a/nixos/modules/services/web-apps/catask/default.nix b/nixos/modules/services/web-apps/catask/default.nix
new file mode 100644
index 000000000000..c0cf590dfe80
--- /dev/null
+++ b/nixos/modules/services/web-apps/catask/default.nix
@@ -0,0 +1,235 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.catask;
+  configFormat = pkgs.formats.json { };
+  defaultConfig = builtins.fromJSON (builtins.readFile ./config.example.json);
+  python = (
+    pkgs.python3.withPackages (
+      python-pkgs: with python-pkgs; [
+        flask
+        gunicorn
+        markupsafe
+        pillow
+        python-dotenv
+        psycopg
+        humanize
+        mistune
+        bleach
+        pathlib2
+        flask-babel
+        flask-compress
+        requests
+        yoyo-migrations
+        ago
+        lupa
+        authlib
+        sentry-sdk
+        mastodon-py
+      ]
+    )
+  );
+  inherit (lib)
+    mkIf
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    getExe
+    literalExpression
+    types
+    ;
+in
+{
+  options = {
+    services.catask = {
+      enable = lib.mkEnableOption "catask";
+
+      package = lib.mkPackageOption pkgs "catask" { };
+
+      autoStart = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to start catask automatically.
+        '';
+      };
+
+      listenAddress = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = ''
+          Address to listen on.
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8000;
+        description = ''
+          Which port catask will use.
+        '';
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to open the catask port in the firewall.
+        '';
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "catask";
+        description = ''
+          User account under which catask runs.
+        '';
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "catask";
+        description = ''
+          Group account under which catask runs.
+        '';
+      };
+
+      dotenvPath = lib.mkOption {
+        type = lib.types.str;
+        example = "\${config.sops.templates.\"cataskenv\".path}";
+        description = ''
+          Path to the .env file for catask.
+          Since it includes secrets, it's recommended to generate it using something like sops.
+
+          See <https://codeberg.org/catask-org/catask/src/branch/main/.env.example> and  <https://docs.catask.org/getting-started/installation/bare-metal/#post-install>
+        '';
+      };
+
+      workDir = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          Path to the working directory, where the config file and catask will be linked into and used to store emojis and alike.
+
+          See <https://codeberg.org/catask-org/catask/src/branch/main/constants.py>
+        '';
+        default = "/var/lib/catask";
+      };
+
+      configPath = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          Use this if you need to provide your own config file instead of generating it with nix, such as for including secrets with sops.
+
+          If set to anything but "/etc/catask/config.json", services.catask.settings will have no effect.
+        '';
+        default = "/etc/catask/config.json";
+      };
+
+      settings = mkOption {
+        type = configFormat.type;
+        description = ''
+          Configuration for catask. The attributes are serialized to JSON in config.json.
+
+          See <https://codeberg.org/catask-org/catask/src/branch/main/config.example.json>
+        '';
+        default = defaultConfig;
+        apply = lib.recursiveUpdate defaultConfig;
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.catask = {
+      description = "catask server";
+      path = [
+        python
+      ];
+      serviceConfig = {
+        # Currently Catask does not let you override config or mutable paths, so this very cursed script is needed
+        ExecStartPre = pkgs.writeScript "catask-server-setup" ''
+          #!${pkgs.runtimeShell}
+
+          mkdir -p "${cfg.workDir}"
+          chown ${cfg.user}:${cfg.group} "${cfg.workDir}"
+          cd "${cfg.workDir}"
+          for i in ${cfg.package}/share/catask/*
+          do
+            if [ "$i" = "${cfg.package}/share/catask/static" ]; then
+                mkdir -p "${cfg.workDir}/static"
+                cp -R --update=none "$i/" "${cfg.workDir}/"
+                chown -R ${cfg.user}:${cfg.group} "${cfg.workDir}/static"
+            else
+                ln -sf "$i" "${cfg.workDir}/"
+            fi;
+          done
+
+          ln -sf "${cfg.dotenvPath}" "${cfg.workDir}/.env"
+          cp --update=all "${cfg.configPath}" "${cfg.workDir}/config.json"
+          chmod 744 "${cfg.workDir}/config.json"
+        '';
+        ExecStart = pkgs.writeScript "catask-server" ''
+          #!${pkgs.runtimeShell}
+          cd "${cfg.workDir}"
+          if [ -e "${cfg.workDir}/db-created" ]; then
+            echo
+          else
+            echo initializing db
+            ${python}/bin/flask init-db
+            touch "${cfg.workDir}/db-created"
+          fi;
+          ${python}/bin/gunicorn -w 4 app:app --bind ${cfg.listenAddress}:${toString cfg.port}
+        '';
+        User = cfg.user;
+        Group = cfg.group;
+        CacheDirectory = "catask";
+        StateDirectory = "catask";
+        RuntimeDirectory = "catask";
+        WorkingDirectory = cfg.workDir;
+        ReadWritePaths = [ cfg.workDir ];
+        Restart = "on-failure";
+        RestartSec = 5;
+      };
+      wantedBy = mkIf cfg.autoStart [ "multi-user.target" ];
+      wants = [ "network.target" ];
+    };
+
+    environment.etc = {
+      "catask/config.json".source = configFormat.generate "config.json" cfg.settings;
+    };
+
+    users.users = lib.optionalAttrs (cfg.user == "catask") {
+      catask = {
+        home = "${cfg.workDir}";
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+    users.groups = lib.optionalAttrs (cfg.group == "catask") {
+      catask = { };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    services.postgresql = {
+      enable = true;
+      ensureDatabases = [ "catask" ];
+      ensureUsers = [
+        {
+          name = cfg.user;
+          ensureDBOwnership = lib.optionalAttrs (cfg.user == "catask") true;
+        }
+      ];
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.luNeder ];
+}
