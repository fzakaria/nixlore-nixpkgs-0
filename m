From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hebbot: rework module, add integration test
Date: Fri, 26 Jun 2026 09:19:52 +0000
Message-ID: <535558.patch.1bfb450ee2e3@nixpkgs.nixlore.dev>
In-Reply-To: <535558@nixpkgs.nixlore.dev>
References: <535558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535558/commits/1bfb450ee2e3e09aaaf43197b1d6cdac283f9d9b
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: openai/gpt-6-astra
---
 .../manual/release-notes/rl-2611.section.md   |   3 +
 nixos/modules/services/matrix/hebbot.nix      | 252 +++++++++++++++--
 nixos/tests/all-tests.nix                     |   2 +
 nixos/tests/matrix/hebbot-module-options.nix  |  31 +++
 nixos/tests/matrix/hebbot.nix                 | 253 ++++++++++++++++++
 pkgs/by-name/he/hebbot/package.nix            |   3 +
 6 files changed, 515 insertions(+), 29 deletions(-)
 create mode 100644 nixos/tests/matrix/hebbot-module-options.nix
 create mode 100644 nixos/tests/matrix/hebbot.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3e5d224e5a3f..7d882dec9b32 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -188,6 +188,9 @@
   - The full-text search backend changed from Whoosh to Tantivy. The search index is rebuilt automatically on the first start after upgrading, which can take a while for large document sets.
   - Some settings changed or were removed (for example, an external database now needs an explicit `PAPERLESS_DBENGINE`); review your `services.paperless.settings` against the migration guide.
 
+- `services.hebbot` has been updated to hebbot 3.0 which replaces the `templates.project`, `templates.report` and `templates.section` options with a single `template` option requiring a MiniJinja template.
+  - It is not possible anymore to specify a bot password through `environment.BOT_PASSWORD`, use `botPasswordFile` instead.
+
 - `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
 
 - Nginx no longer includes the unmaintained dav module per default.
diff --git a/nixos/modules/services/matrix/hebbot.nix b/nixos/modules/services/matrix/hebbot.nix
index d4c2daf47ab4..9e57a59b1188 100644
--- a/nixos/modules/services/matrix/hebbot.nix
+++ b/nixos/modules/services/matrix/hebbot.nix
@@ -12,20 +12,19 @@ let
     mkIf
     types
     ;
-  format = pkgs.formats.toml { };
+  toml = pkgs.formats.toml { };
   cfg = config.services.hebbot;
-  settingsFile = format.generate "config.toml" cfg.settings;
-  mkTemplateOption =
-    templateName:
-    mkOption {
-      type = types.path;
-      description = ''
-        A path to the Markdown file for the ${templateName}.
-      '';
-    };
+  settingsFile = toml.generate "config.toml" cfg.settings;
+  stateDirectory = lib.removePrefix "/var/lib/" cfg.dataDir;
 in
 {
-  meta.maintainers = [ ];
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "hebbot" "templates" ] ''
+      Hebbot 3.0 uses a single template. Set services.hebbot.template to a
+      combined template compatible with Hebbot 3.0 instead.
+    '')
+  ];
+
   options.services.hebbot = {
     enable = mkEnableOption "hebbot";
     package = lib.mkPackageOption pkgs "hebbot" { };
@@ -38,13 +37,36 @@ in
         as it would be world readable.
       '';
     };
-    templates = {
-      project = mkTemplateOption "project template";
-      report = mkTemplateOption "report template";
-      section = mkTemplateOption "section template";
+    template = mkOption {
+      type = types.path;
+      description = "Path to the report template used by Hebbot 3.0.";
+    };
+
+    environment = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      example = {
+        HOMESERVER_URL = "https://matrix.example.org";
+      };
+      description = ''
+        Environment variables passed to Hebbot. Set HOMESERVER_URL if the
+        homeserver cannot be discovered from the bot's Matrix user ID.
+        CONFIG_PATH, TEMPLATE_PATH and STORE_PATH are set by the module.
+        Use botPasswordFile rather than setting BOT_PASSWORD here, as these
+        values are stored in the world-readable Nix store.
+      '';
+    };
+
+    dataDir = mkOption {
+      type = types.str;
+      default = "/var/lib/hebbot";
+      description = ''
+        The directory where Hebbot stores its stateful data. Must be a
+        normalized path below /var/lib, managed by systemd for the dynamic user.
+      '';
     };
+
     settings = mkOption {
-      type = format.type;
       default = { };
       description = ''
         Configuration for Hebbot, see, for examples:
@@ -52,35 +74,207 @@ in
         - <https://github.com/matrix-org/twim-config/blob/master/config.toml>
         - <https://gitlab.gnome.org/Teams/Websites/thisweek.gnome.org/-/blob/main/hebbot/config.toml>
       '';
+      type = types.submodule {
+        freeformType = toml.type;
+
+        options = {
+          bot_user_id = mkOption {
+            type = types.str;
+            description = ''
+              Matrix User ID of the bot.
+            '';
+          };
+          reporting_room_id = mkOption {
+            type = types.str;
+            description = ''
+              Room ID of the room the bot will report to.
+            '';
+          };
+          admin_room_id = mkOption {
+            type = types.str;
+            description = ''
+              Room ID of the room in which the bot is administered.
+            '';
+          };
+          notice_emoji = mkOption {
+            type = types.str;
+            default = "⭕";
+            description = ''
+              Emoji the bot uses for a post.
+            '';
+          };
+          restrict_notice = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Restrict section and project reactions to editors, and prevent
+              non-editors from approving other users' reports with the notice emoji.
+            '';
+          };
+          min_length = mkOption {
+            type = types.ints.unsigned;
+            default = 30;
+            description = ''
+              Reports must exceed this message length in bytes to be stored.
+            '';
+          };
+          ack_text = mkOption {
+            type = types.str;
+            default = "✅ Thanks for the report {{user}}, I'll store your update!";
+            description = ''
+              Acknowledgement sent when a report is stored. The placeholder
+              {{user}} is replaced with the reporter's display name. Set to an
+              empty string to disable acknowledgements.
+            '';
+          };
+          verbs = mkOption {
+            type = types.listOf types.str;
+            default = [
+              "reports"
+              "says"
+              "announces"
+            ];
+            description = "Verbs available to the report template for introducing reports.";
+          };
+          update_config_command = mkOption {
+            type = types.str;
+            default = "${pkgs.coreutils}/bin/true";
+            defaultText = lib.literalExpression ''"''${pkgs.coreutils}/bin/true"'';
+            description = ''
+              Command executed by !update-config. Defaults to a no-op because the
+              configuration and template are managed declaratively by NixOS.
+            '';
+          };
+          editors = mkOption {
+            type = types.listOf types.str;
+            default = [ ];
+            description = ''
+              List of Matrix IDs that are editors of this bot.
+            '';
+          };
+          sections = mkOption {
+            type = types.listOf (
+              types.submodule {
+                options = {
+                  emoji = mkOption {
+                    type = types.str;
+                    description = "Reaction emoji used to select this section.";
+                  };
+                  name = mkOption {
+                    type = types.str;
+                    description = "Unique section name referenced by projects.";
+                  };
+                  title = mkOption {
+                    type = types.str;
+                    description = "Section title available to the report template.";
+                  };
+                  order = mkOption {
+                    type = types.ints.u32;
+                    description = "Section sorting order, from lowest to highest.";
+                  };
+                  usual_reporters = mkOption {
+                    type = types.listOf types.str;
+                    default = [ ];
+                    description = "Matrix user IDs whose reports belong in this section by default.";
+                  };
+                };
+              }
+            );
+            default = [ ];
+            description = "Sections into which reports can be grouped.";
+          };
+          projects = mkOption {
+            type = types.listOf (
+              types.submodule {
+                options = {
+                  emoji = mkOption {
+                    type = types.str;
+                    description = "Reaction emoji used to select this project.";
+                  };
+                  name = mkOption {
+                    type = types.str;
+                    description = "Unique project name.";
+                  };
+                  title = mkOption {
+                    type = types.str;
+                    description = "Project title available to the report template.";
+                  };
+                  description = mkOption {
+                    type = types.str;
+                    description = "Project description available to the report template.";
+                  };
+                  website = mkOption {
+                    type = types.str;
+                    description = "Project website URL available to the report template.";
+                  };
+                  default_section = mkOption {
+                    type = types.str;
+                    description = "Name of the section used for this project by default.";
+                  };
+                };
+              }
+            );
+            default = [ ];
+            description = "Projects to which reports can be assigned.";
+          };
+        };
+      };
     };
   };
 
   config = mkIf cfg.enable {
+    warnings =
+      lib.optional (cfg.environment ? BOT_PASSWORD)
+        "services.hebbot.environment.BOT_PASSWORD will be overwritten by the startup script. Use services.hebbot.botPasswordFile instead.";
+
+    assertions = [
+      {
+        assertion =
+          lib.hasPrefix "/var/lib/" cfg.dataDir
+          && lib.all (part: part != "" && part != "." && part != "..") (lib.splitString "/" stateDirectory)
+          && !(lib.hasInfix "\n" cfg.dataDir)
+          && !(lib.hasInfix "\r" cfg.dataDir)
+          && !(lib.hasInfix ":" cfg.dataDir)
+          && !(lib.hasInfix "%" cfg.dataDir);
+        message = "services.hebbot.dataDir must be a normalized path strictly below /var/lib without colons, percent signs or newlines.";
+      }
+    ];
+
+    services.hebbot.environment = {
+      CONFIG_PATH = lib.mkDefault (toString settingsFile);
+      TEMPLATE_PATH = lib.mkDefault (toString cfg.template);
+      STORE_PATH = lib.mkDefault "${cfg.dataDir}/store.json";
+    };
     systemd.services.hebbot = {
       description = "hebbot - a TWIM-style Matrix bot written in Rust";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
 
-      preStart = ''
-        ln -sf ${cfg.templates.project} ./project_template.md
-        ln -sf ${cfg.templates.report} ./report_template.md
-        ln -sf ${cfg.templates.section} ./section_template.md
-        ln -sf ${settingsFile} ./config.toml
-      '';
-
+      environment = cfg.environment;
       script = ''
-        export BOT_PASSWORD="$(cat $CREDENTIALS_DIRECTORY/bot-password-file)"
-        ${lib.getExe cfg.package}
+        export BOT_PASSWORD="$(cat "$CREDENTIALS_DIRECTORY/bot-password-file")"
+        exec ${lib.getExe cfg.package}
       '';
-
       serviceConfig = {
+        LoadCredential = "bot-password-file:${cfg.botPasswordFile}";
+        StateDirectory = stateDirectory;
+        StateDirectoryMode = "0700";
+        WorkingDirectory = cfg.dataDir;
+
         DynamicUser = true;
+        PrivateTmp = true;
+        ProtectHome = true;
+        ProtectSystem = "strict";
+        NoNewPrivileges = true;
+        UMask = "0077";
+
         Restart = "on-failure";
-        LoadCredential = "bot-password-file:${cfg.botPasswordFile}";
         RestartSec = "10s";
-        StateDirectory = "hebbot";
-        WorkingDirectory = "/var/lib/hebbot";
       };
     };
   };
+  meta = {
+    maintainers = with lib.maintainers; [ skowalak ];
+    teams = [ lib.teams.matrix ];
+  };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fea34f717234..a1fe4516d1ba 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -862,6 +862,8 @@ in
   headplane = runTest ./headplane.nix;
   headscale = runTest ./headscale.nix;
   healthchecks = runTest ./web-apps/healthchecks.nix;
+  hebbot = runTest ./matrix/hebbot.nix;
+  hebbot-module-options = pkgs.callPackage ./matrix/hebbot-module-options.nix { };
   hedgedoc = runTest ./hedgedoc.nix;
   herbstluftwm = runTest ./herbstluftwm.nix;
   # This test happens to work on x86_64-linux but not on other platforms.
diff --git a/nixos/tests/matrix/hebbot-module-options.nix b/nixos/tests/matrix/hebbot-module-options.nix
new file mode 100644
index 000000000000..5831f89bee6e
--- /dev/null
+++ b/nixos/tests/matrix/hebbot-module-options.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  nixos,
+  runCommand,
+}:
+let
+  passwordWarning = "services.hebbot.environment.BOT_PASSWORD will be overwritten by the startup script. Use services.hebbot.botPasswordFile instead.";
+  hasPasswordWarning =
+    enable: environment:
+    lib.elem passwordWarning
+      (nixos {
+        system.stateVersion = "26.05";
+        services.hebbot = {
+          inherit enable environment;
+          template = "/run/hebbot-template.md";
+          botPasswordFile = "/run/hebbot-password";
+          settings = {
+            bot_user_id = "@hebbot:matrix.test";
+            reporting_room_id = "!reporting:matrix.test";
+            admin_room_id = "!admin:matrix.test";
+          };
+        };
+      }).config.warnings;
+in
+assert !(hasPasswordWarning true { });
+assert hasPasswordWarning true { BOT_PASSWORD = "unused-test-password"; };
+assert hasPasswordWarning true { BOT_PASSWORD = ""; };
+assert !(hasPasswordWarning false { BOT_PASSWORD = "unused-test-password"; });
+runCommand "hebbot-module-options-test" { } ''
+  touch "$out"
+''
diff --git a/nixos/tests/matrix/hebbot.nix b/nixos/tests/matrix/hebbot.nix
new file mode 100644
index 000000000000..5134a5a2dc6e
--- /dev/null
+++ b/nixos/tests/matrix/hebbot.nix
@@ -0,0 +1,253 @@
+{ lib, pkgs, ... }:
+let
+  template = pkgs.writeText "hebbot-template.md" ''
+    # Integration news
+    {% for key, entry in sections | dictsort %}
+    ## {{ entry.section.title }}
+    {% for item in entry.news %}
+    {{ item.reporter_id }}: {{ item.message }}
+    {% endfor %}
+    {% endfor %}
+  '';
+in
+{
+  name = "hebbot";
+
+  nodes.machine =
+    { config, ... }:
+    {
+      services.matrix-synapse = {
+        enable = true;
+        settings = {
+          server_name = "matrix.test";
+          database.name = "sqlite3";
+          enable_registration = true;
+          enable_registration_without_verification = true;
+          report_stats = false;
+          rc_registration = {
+            per_second = 100;
+            burst_count = 100;
+          };
+          rc_message = {
+            per_second = 100;
+            burst_count = 100;
+          };
+          listeners = [
+            {
+              port = 8008;
+              bind_addresses = [ "127.0.0.1" ];
+              type = "http";
+              tls = false;
+              resources = [
+                {
+                  names = [ "client" ];
+                  compress = false;
+                }
+              ];
+            }
+          ];
+        };
+      };
+
+      services.hebbot = {
+        enable = true;
+        botPasswordFile = "/run/hebbot-password";
+        dataDir = "/var/lib/hebbot-integration";
+        inherit template;
+        environment = {
+          HOMESERVER_URL = "http://127.0.0.1:8008";
+          RUST_LOG = "warn,hebbot=info";
+        };
+        settings = {
+          bot_user_id = "@hebbot:matrix.test";
+          reporting_room_id = "!reporting:matrix.test";
+          admin_room_id = "!admin:matrix.test";
+          notice_emoji = "⭕";
+          restrict_notice = true;
+          editors = [ "@editor:matrix.test" ];
+          min_length = 10;
+          ack_text = "Report stored for {{user}}";
+          sections = [
+            {
+              name = "integration";
+              title = "Integration section";
+              emoji = "🧪";
+              order = 100;
+              usual_reporters = [ ];
+            }
+          ];
+          projects = [ ];
+        };
+      };
+
+      systemd.services.hebbot = {
+        wantedBy = lib.mkForce [ ];
+        serviceConfig.BindReadOnlyPaths = [
+          "/run/hebbot-config.toml:${config.systemd.services.hebbot.environment.CONFIG_PATH}"
+        ];
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      import json
+      import secrets
+      import shlex
+      import time
+      from datetime import timedelta
+      from urllib.parse import quote
+
+      start_all()
+      machine.wait_for_unit("matrix-synapse.service")
+      machine.wait_for_open_port(8008)
+      machine.fail("systemctl is-active hebbot.service")
+
+      def api(method, path, data=None, token=None, raw=False):
+          command = ["curl", "--fail-with-body", "--silent", "--show-error", "--max-time", "30", "-X", method]
+          if token:
+              command += ["-H", "Authorization: Bearer " + token]
+          if data is not None:
+              command += ["-H", "Content-Type: application/json", "--data-binary", json.dumps(data)]
+          command += ["http://127.0.0.1:8008/_matrix/" + path]
+          result = machine.succeed(shlex.join(command))
+          return result if raw else json.loads(result)
+
+      def register(username, password):
+          return api("POST", "client/v3/register", {
+              "username": username,
+              "password": password,
+              "auth": {"type": "m.login.dummy"},
+          })["access_token"]
+
+      def runtime_file(path, contents):
+          machine.succeed("umask 077; printf %s " + shlex.quote(contents) + " > " + shlex.quote(path))
+
+      bot_id = "@hebbot:matrix.test"
+      password = secrets.token_urlsafe(32)
+      register("hebbot", password)
+      editor = register("editor", secrets.token_urlsafe(32))
+      reporter = register("reporter", secrets.token_urlsafe(32))
+      runtime_file("/run/hebbot-password", password)
+      machine.succeed("test $(stat -c %a /run/hebbot-password) = 600")
+
+      def create_room(name):
+          return api("POST", "client/v3/createRoom", {
+              "name": name,
+              "preset": "private_chat",
+              "invite": [bot_id],
+          }, editor)["room_id"]
+
+      reporting_room = create_room("Reporting")
+      admin_room = create_room("Administration")
+      api("POST", "client/v3/rooms/" + quote(reporting_room, safe="") + "/invite", {
+          "user_id": "@reporter:matrix.test",
+      }, editor)
+      api("POST", "client/v3/join/" + quote(reporting_room, safe=""), {}, reporter)
+      for room in (reporting_room, admin_room):
+          state = api("GET", "client/v3/rooms/" + quote(room, safe="") + "/state", token=editor)
+          assert not any(event["type"] == "m.room.encryption" for event in state)
+
+      config = machine.succeed("cat ${nodes.machine.systemd.services.hebbot.environment.CONFIG_PATH}")
+      config = config.replace("!reporting:matrix.test", reporting_room).replace("!admin:matrix.test", admin_room)
+      runtime_file("/run/hebbot-config.toml", config)
+      machine.succeed("chmod 644 /run/hebbot-config.toml")
+
+      def wait_for_sync():
+          machine.wait_for_unit("hebbot.service")
+          invocation = machine.succeed("systemctl show hebbot.service -p InvocationID --value").strip()
+          try:
+              machine.wait_until_succeeds(
+                  "journalctl _SYSTEMD_INVOCATION_ID=" + invocation + " --no-pager | grep -F 'Started syncing'",
+                  timeout=timedelta(seconds=120),
+              )
+          except Exception:
+              machine.log(machine.succeed("journalctl -u hebbot.service --no-pager -n 100"))
+              raise
+
+      def send(room, content, token=editor, event_type="m.room.message"):
+          return api("PUT", "client/v3/rooms/" + quote(room, safe="") + "/send/" + event_type + "/" + secrets.token_hex(16), content, token)["event_id"]
+
+      def message(room, body):
+          return send(room, {"msgtype": "m.text", "body": body})
+
+      def wait_for_event(room, predicate, excluded=()):
+          for _ in range(60):
+              events = api("GET", "client/v3/rooms/" + quote(room, safe="") + "/messages?dir=b&limit=100", token=editor)["chunk"]
+              for event in events:
+                  if event["sender"] == bot_id and event["event_id"] not in excluded and predicate(event["content"]):
+                      return event
+              time.sleep(1)
+          raise AssertionError("Timed out waiting for Hebbot in " + room)
+
+      store_path = "${nodes.machine.services.hebbot.dataDir}/store.json"
+
+      def wait_for_store(predicate):
+          for _ in range(60):
+              status, output = machine.execute("cat " + shlex.quote(store_path))
+              if status == 0:
+                  try:
+                      store = json.loads(output)
+                      if predicate(store):
+                          return store
+                  except json.JSONDecodeError:
+                      pass
+              time.sleep(1)
+          raise AssertionError("Timed out waiting for persistent news")
+
+      with subtest("startup with runtime credentials and invited rooms"):
+          machine.systemctl("start hebbot.service")
+          wait_for_sync()
+          startup = wait_for_event(admin_room, lambda content: content.get("body") == "✅ Started hebbot!")
+          for room in (reporting_room, admin_room):
+              membership = api("GET", "client/v3/rooms/" + quote(room, safe="") + "/state/m.room.member/" + quote(bot_id, safe=""), token=editor)
+              assert membership["membership"] == "join"
+          message(admin_room, "!about")
+          wait_for_event(admin_room, lambda content: "Hebbot version 3.0" in content.get("body", ""))
+          unit = machine.succeed("systemctl cat hebbot.service")
+          assert "LoadCredential=bot-password-file:/run/hebbot-password" in unit, unit
+
+      with subtest("news submission and editor section reaction"):
+          news = "The integration test preserves this news across a service restart."
+          event_id = send(reporting_room, {
+              "msgtype": "m.text",
+              "body": "hebbot: " + news,
+              "m.mentions": {"user_ids": [bot_id]},
+          }, reporter)
+          wait_for_event(reporting_room, lambda content: "Report stored for" in content.get("body", ""))
+          wait_for_store(lambda store: event_id in store)
+          reaction_id = send(reporting_room, {
+              "m.relates_to": {"rel_type": "m.annotation", "event_id": event_id, "key": "🧪"},
+          }, event_type="m.reaction")
+          saved = wait_for_store(lambda store: store.get(event_id, {}).get("section_names", {}).get(reaction_id) == "integration")
+          assert saved[event_id]["message"] == news
+          assert saved[event_id]["reporter_id"] == "@reporter:matrix.test"
+          wait_for_event(admin_room, lambda content: "@editor:matrix.test added @reporter:matrix.test" in content.get("body", "") and "Integration section" in content["body"])
+
+      with subtest("persistent news and uploaded markdown after restart"):
+          previous = machine.succeed("systemctl show hebbot.service -p InvocationID --value").strip()
+          machine.systemctl("stop hebbot.service")
+          persisted = json.loads(machine.succeed("cat " + shlex.quote(store_path)))
+          assert persisted == saved
+          machine.succeed("test $(stat -c %a " + shlex.quote(store_path) + ") = 600")
+          machine.systemctl("start hebbot.service")
+          wait_for_sync()
+          assert machine.succeed("systemctl show hebbot.service -p InvocationID --value").strip() != previous
+          wait_for_event(admin_room, lambda content: content.get("body") == "✅ Started hebbot!", excluded=[startup["event_id"]])
+          assert json.loads(machine.succeed("cat " + shlex.quote(store_path))) == saved
+          message(admin_room, "!render")
+          attachment = wait_for_event(admin_room, lambda content: content.get("msgtype") == "m.file" and content.get("body") == "rendered.md")
+          uri = attachment["content"]["url"]
+          assert uri.startswith("mxc://matrix.test/")
+          server, media_id = uri.removeprefix("mxc://").split("/", 1)
+          markdown = api("GET", "client/v1/media/download/" + quote(server, safe="") + "/" + quote(media_id, safe=""), token=editor, raw=True)
+          assert "# Integration news" in markdown
+          assert "## Integration section" in markdown
+          assert "@reporter:matrix.test: " + news in markdown
+          assert markdown.count(news) == 1
+          wait_for_event(admin_room, lambda content: "Rendered markdown is including 1 news, 0 image(s) and 0 video(s)!" in content.get("body", ""))
+          assert machine.succeed("systemctl show hebbot.service -p NRestarts --value").strip() == "0"
+          machine.succeed("test $(stat -c %a /run/hebbot-password) = 600")
+          machine.wait_for_unit("hebbot.service")
+    '';
+}
diff --git a/pkgs/by-name/he/hebbot/package.nix b/pkgs/by-name/he/hebbot/package.nix
index c294b4fd32ee..3cf5eb4360b8 100644
--- a/pkgs/by-name/he/hebbot/package.nix
+++ b/pkgs/by-name/he/hebbot/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  nixosTests,
   runCommand,
   sqlite,
 }:
@@ -31,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.OPENSSL_NO_VENDOR = 1;
 
   passthru.tests = {
+    nixos = nixosTests.hebbot;
+    module-options = nixosTests.hebbot-module-options;
     startup = runCommand "hebbot-startup-test" { } ''
       unset BOT_PASSWORD
       export CONFIG_PATH="$TMPDIR/missing-config.toml"
