From: "gmvar" <gmvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/greetd: generate INI-style config instead of TOML
Date: Fri, 31 Jul 2026 20:17:03 +0000
Message-ID: <547888.patch.454881916540@nixpkgs.nixlore.dev>
In-Reply-To: <547888@nixpkgs.nixlore.dev>
References: <547888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547888/commits/4548819165402f877a8f21deac75215358769d71
X-GitHub-Login: gmvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetd replaced its TOML config parser with its own line-oriented
"inish" format a while ago, which looks superficially like TOML/INI
but cannot represent multi-line strings. Nix strings containing
newlines (e.g. a `default_session.command` written with `''...''`
and shell line continuations) were serialized as TOML multi-line
strings, producing a config file greetd fails to parse
("expected equals sign on line, but found none").

Switch settingsFormat to pkgs.formats.ini, matching greetd's actual
flat section/key/value shape, and quote and escape string values
(backslashes, quotes, and newlines) so that multi-line strings are
still representable on a single physical line and round-trip
correctly through greetd's unquoting/unescaping.

Resolves #527565

Assisted-by: Claude (claude-sonnet-5)
---
 .../services/display-managers/greetd.nix      | 27 ++++++++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/greetd-multiline-command.nix      | 58 +++++++++++++++++++
 3 files changed, 84 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/greetd-multiline-command.nix

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index 2f5746911cd1..4135732eaf6c 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -8,7 +8,30 @@
 let
   cfg = config.services.greetd;
   tty = "tty1";
-  settingsFormat = pkgs.formats.toml { };
+
+  # greetd no longer uses TOML for its configuration file: it now uses its own
+  # line-oriented "inish" format, which looks like TOML/INI but doesn't support
+  # TOML features such as multi-line strings, and requires string values to be
+  # escaped and quoted on a single line rather than emitted as-is.
+  # See https://github.com/NixOS/nixpkgs/issues/527565 and
+  # https://lists.sr.ht/~kennylevinsen/greetd-devel/%3C9bf809bb-c941-4672-8868-41d1e1d70b0b@arne.beer%3E
+  escapeGreetdString =
+    builtins.replaceStrings
+      [ "\\" "\"" "\n" "\r" "\t" ]
+      [ "\\\\" "\\\"" "\\n" "\\r" "\\t" ];
+
+  settingsFormat = pkgs.formats.ini {
+    mkKeyValue =
+      k: v:
+      let
+        valueString =
+          if builtins.isString v then
+            ''"${escapeGreetdString v}"''
+          else
+            lib.generators.mkValueStringDefault { } v;
+      in
+      "${lib.escape [ "=" ] k} = ${valueString}";
+  };
 in
 {
   imports = [
@@ -136,7 +159,7 @@ in
       };
 
       serviceConfig = {
-        ExecStart = "${lib.getExe cfg.package} --config ${settingsFormat.generate "greetd.toml" cfg.settings}";
+        ExecStart = "${lib.getExe cfg.package} --config ${settingsFormat.generate "greetd.conf" cfg.settings}";
 
         Restart = lib.mkIf cfg.restart "on-success";
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9eac63329dff..f2ea18c65c74 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -728,6 +728,7 @@ in
   graphite = runTest ./graphite.nix;
   grav = runTest ./web-apps/grav.nix;
   graylog = runTest ./graylog.nix;
+  greetd-multiline-command = runTest ./greetd-multiline-command.nix;
   greetd-no-shadow = runTest ./greetd-no-shadow.nix;
   grocy = runTest ./grocy.nix;
   grow-partition = runTest ./grow-partition.nix;
diff --git a/nixos/tests/greetd-multiline-command.nix b/nixos/tests/greetd-multiline-command.nix
new file mode 100644
index 000000000000..ea44c19f2263
--- /dev/null
+++ b/nixos/tests/greetd-multiline-command.nix
@@ -0,0 +1,58 @@
+{ ... }:
+{
+  name = "greetd-multiline-command";
+  meta = {
+    maintainers = [ ];
+  };
+
+  nodes.machine =
+    { pkgs, lib, ... }:
+    {
+      users.users.alice = {
+        isNormalUser = true;
+        group = "alice";
+        password = "foobar";
+      };
+      users.groups.alice = { };
+
+      # This means login(1) breaks, so we must use greetd/agreety instead.
+      security.shadow.enable = false;
+
+      # Regression test for https://github.com/NixOS/nixpkgs/issues/527565:
+      # greetd's configuration format is line-oriented and cannot represent a
+      # literal newline inside a value, so a multi-line `command` (as commonly
+      # written with Nix's `''...''` strings and shell line continuations)
+      # must still be serialized correctly instead of producing a config file
+      # that greetd fails to parse.
+      services.greetd = {
+        enable = true;
+        settings = {
+          default_session = {
+            command = ''
+              ${pkgs.greetd}/bin/agreety \
+                --cmd bash
+            '';
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    machine.start()
+
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_until_succeeds("pgrep -f 'agretty.*tty1'")
+    machine.screenshot("postboot")
+
+    with subtest("Log in as alice on a virtual console"):
+        machine.wait_until_tty_matches("1", "login: ")
+        machine.send_chars("alice\n")
+        machine.wait_until_tty_matches("1", "login: alice")
+        machine.wait_until_succeeds("pgrep login")
+        machine.wait_until_tty_matches("1", "Password: ")
+        machine.send_chars("foobar\n")
+        machine.wait_until_succeeds("pgrep -u alice bash")
+        machine.send_chars("touch done\n")
+        machine.wait_for_file("/home/alice/done")
+  '';
+}
