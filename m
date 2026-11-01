From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/mautrix: fail cleanly on missing registrations
Date: Sun, 01 Nov 2026 14:10:11 +0000
Message-ID: <581772.patch.303491bc0446@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/303491bc04463bd750e3df8902d016dae0ab76f5
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- isolate registration generation with PrivateUsers=full
- refuse to start Synapse when a managed registration is missing or empty
- cover initial registration failure and recovery in VM tests

Assisted-by: Kimi Code (Kimi for Coding)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +-
 .../services/matrix/mautrix/common.nix        |  9 +++++
 nixos/tests/matrix/mautrix.nix                | 39 ++++++++++++++++++-
 3 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index de4567d48a52..a7e2fd47aa0d 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -48,7 +48,7 @@
   - An explicit `settings.bridge.permissions` replaces the module's default permissions. If you previously added individual users or domains and also want relay access for everyone else, include `"*" = "relay";` explicitly.
   - Secret substitution now fails if a referenced `$VAR` or `${VAR}` environment variable is unset (previously `envsubst` replaced unset variables with an empty string), and `$$` now expands to a literal `$`.
     Substitution applies to string values, not attribute names: replace any variables in keys (such as a homeserver domain in a permissions map) with their actual names. Only `json::` in the configuration template requests JSON parsing; a secret that starts with those characters remains a string.
-  - Registrations now live under `/var/lib/mautrix-registrations/<service>/`. Local Synapse registration follows the new path automatically. If you copy registrations to another homeserver, update your source path to the bridge's `registrationFile`. The registration service imports existing tokens and the sender localpart on first start. Include the new directory in backups.
+  - Registrations now live under `/var/lib/mautrix-registrations/<service>/`. Local Synapse registration follows the new path automatically. Synapse does not start while a managed registration is missing or unreadable; fix the registration service before starting it. If you copy registrations to another homeserver, update your source path to the bridge's `registrationFile`. The registration service imports existing tokens and the sender localpart on first start. Include the new directory in backups.
   - Synapse gets read access to the registration rather than membership in the bridge's data group. Bridge services run with `UMask = "0077"` for new files; permissions on existing databases are unchanged. Registrations default to `rate_limited = false`, configurable via `rateLimited`.
   - All five bridges now bind `127.0.0.1` by default. Discord, Signal and WhatsApp previously listened on wildcard addresses; Telegram also changes port from `8080` to `29317`. If the homeserver or reverse proxy is on another host, explicitly set `settings.appservice.hostname` to a reachable interface and `settings.appservice.address` to the URL the homeserver should use.
   - For `services.mautrix-signal` and `services.mautrix-whatsapp`, `settings.homeserver.address` no longer defaults to `http://localhost:8448`. The modules detect a local Conduit address or a single loopback HTTP client endpoint on a workerless Synapse. For worker deployments, TLS-only or UNIX-socket-only listeners, or multiple candidate endpoints, set the homeserver client API URL explicitly.
diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index f9392fc6316c..cae02b7ec140 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -550,6 +550,7 @@ let
             Type = "oneshot";
             RemainAfterExit = true;
             PrivateNetwork = true;
+            PrivateUsers = "full";
             ExecStart = lib.escapeShellArgs [
               (lib.getExe generateRegistration)
               configFile
@@ -633,6 +634,14 @@ let
             matrix-synapse = lib.mkIf (registered != [ ]) {
               wants = map (b: b.registrationUnit) registered;
               after = map (b: b.registrationUnit) registered;
+              serviceConfig.ExecCondition = pkgs.writeShellScript "mautrix-check-registrations" ''
+                for registration in ${lib.escapeShellArgs (map (b: b.registrationFile) registered)}; do
+                  if [ ! -r "$registration" ] || [ ! -s "$registration" ]; then
+                    printf 'Mautrix registration file %s is missing or unreadable. Check the corresponding registration service before starting Synapse.\n' "$registration" >&2
+                    exit 1
+                  fi
+                done
+              '';
             };
           }
         ]
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index e80ec8c889de..7743a279436e 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -6,6 +6,7 @@ let
   unit = "mautrix-${bridgeType}";
   dataDir = "/var/lib/${unit}";
   rotationEnv = "/run/${unit}-tokens.env";
+  failureEnv = "/run/${unit}-registration-failure.env";
   encryption = {
     allow = false;
     default = false;
@@ -55,9 +56,17 @@ in
           TGCFG_APPSERVICE__PORT_FILE=${pkgs.writeText "mautrix-test-port" "29317\n"}
         '')
       ]
-      ++ lib.optional (bridgeType == "whatsapp") rotationEnv;
+      ++ lib.optional (bridgeType == "whatsapp") rotationEnv
+      ++ [ failureEnv ];
       settings = {
         inherit encryption;
+        logging.writers = [
+          {
+            type = "stdout";
+            format = "$FAILURE_SECRET";
+            time_format = " ";
+          }
+        ];
         appservice.as_token = lib.mkIf (bridgeType == "whatsapp") "$AS_TOKEN";
         appservice.hs_token = lib.mkIf (bridgeType == "whatsapp") "$HS_TOKEN";
         env_config_prefix = lib.mkIf (bridgeType == "telegram") "TGCFG_";
@@ -114,7 +123,10 @@ in
           AS_TOKEN=
           HS_TOKEN=
         ''
-      );
+      )
+      ++ [
+        "f ${failureEnv} 0600 root root - FAILURE_SECRET=pretty-colored"
+      ];
 
     environment.systemPackages = [
       pkgs.curl
@@ -176,6 +188,7 @@ in
 
       with subtest("systemd sandboxing"):
           assert machine.succeed("systemctl show -p PrivateNetwork --value ${unit}-registration.service").strip() == "yes"
+          machine.succeed("systemctl cat ${unit}-registration.service | grep -q '^PrivateUsers=full$'")
           assert machine.succeed("systemctl show -p PrivateNetwork --value ${unit}.service").strip() == "no"
           registration_hardening = machine.succeed(
               "systemctl show ${unit}-registration.service -p CapabilityBoundingSet -p ProtectProc "
@@ -315,5 +328,27 @@ in
           # A migrated DB with the old config archived starts normally.
           machine.succeed("mv ${dataDir}/config.json /root/ && systemctl start ${unit}.service")
           ping_bridge()
+    ''
+    + ''
+
+      with subtest("a missing first registration fails cleanly"):
+          machine.succeed("systemctl stop ${unit}.service")
+          machine.succeed("systemctl stop matrix-synapse.service")
+          machine.succeed("mv ${registrationFile} ${registrationFile}.bak")
+          machine.succeed("printf 'UNRELATED=1\\n' > ${failureEnv}")
+          machine.fail("systemctl restart ${unit}-registration.service")
+          machine.fail("test -e ${registrationFile}")
+          machine.succeed("systemctl start matrix-synapse.service")
+          machine.fail("systemctl is-active --quiet matrix-synapse.service")
+          assert machine.succeed("systemctl show -p Result --value matrix-synapse.service").strip() == "exec-condition"
+          machine.succeed(
+              "journalctl -u matrix-synapse.service --no-pager -n 50 "
+              "| grep -q 'is missing or unreadable. Check the corresponding registration service'"
+          )
+          machine.succeed("printf 'FAILURE_SECRET=pretty-colored\\n' > ${failureEnv}")
+          machine.succeed("mv ${registrationFile}.bak ${registrationFile}")
+          machine.succeed("systemctl start matrix-synapse.service")
+          machine.succeed("systemctl start ${unit}.service")
+          ping_bridge()
     '';
 }
