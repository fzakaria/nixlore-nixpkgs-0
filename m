From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/mautrix: harden bridge systemd services
Date: Sun, 01 Nov 2026 14:10:10 +0000
Message-ID: <581772.patch.845c929bdabb@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/845c929bdabbc0366740936ce94835e99ac63060
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101141010.Qs7lUR0K7FHtnjVJoJeP1fEni9QEE__ksfGN-trctVU@z>

- isolate registration generation from the network
- restrict capabilities, namespaces, /proc, IPC, and address families
- deny writable-executable mappings and add syscall filters
- verify native _FILE overrides and bundled media helpers in VM tests

Assisted-by: Kimi Code (Kimi for Coding)
---
 .../services/matrix/mautrix/common.nix        | 22 +++++--
 .../modules/services/matrix/mautrix/meta.nix  |  1 -
 nixos/tests/matrix/mautrix.nix                | 61 ++++++++++++++++++-
 3 files changed, 77 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index f26e29bd924b..f9392fc6316c 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -14,10 +14,12 @@ let
   };
 
   sandbox = {
+    CapabilityBoundingSet = "";
     LockPersonality = true;
     NoNewPrivileges = true;
     PrivateDevices = true;
     PrivateTmp = true;
+    ProcSubset = "pid";
     ProtectClock = true;
     ProtectControlGroups = true;
     ProtectHome = true;
@@ -25,7 +27,11 @@ let
     ProtectKernelLogs = true;
     ProtectKernelModules = true;
     ProtectKernelTunables = true;
+    ProtectProc = "invisible";
     ProtectSystem = "strict";
+    RemoveIPC = true;
+    RestrictAddressFamilies = [ "AF_UNIX" ];
+    RestrictNamespaces = true;
     RestrictRealtime = true;
     RestrictSUIDSGID = true;
     SystemCallArchitectures = "native";
@@ -352,7 +358,6 @@ let
       description,
       optionPath ? "services.${serviceName}",
       extraPackages ? [ ],
-      memoryDenyWriteExecute ? false,
       extraAssertions ? [ ],
       extraWarnings ? [ ],
     }:
@@ -379,6 +384,16 @@ let
           User = unit;
           Group = unit;
           WorkingDirectory = dataDir;
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+          ];
+          SystemCallFilter = [
+            "@system-service"
+            "~@resources"
+            "~@privileged"
+          ];
         }
         // (
           if managedDataDir then
@@ -534,6 +549,7 @@ let
             EnvironmentFile = envFiles;
             Type = "oneshot";
             RemainAfterExit = true;
+            PrivateNetwork = true;
             ExecStart = lib.escapeShellArgs [
               (lib.getExe generateRegistration)
               configFile
@@ -580,7 +596,7 @@ let
             EnvironmentFile = lib.mkIf useNativeEnvironment envFiles;
             Type = "simple";
             PrivateUsers = true;
-            MemoryDenyWriteExecute = lib.mkIf memoryDenyWriteExecute true;
+            MemoryDenyWriteExecute = true;
             Restart = "on-failure";
             RestartSec = "30s";
             ExecStart = lib.escapeShellArgs [
@@ -643,7 +659,6 @@ let
       settingsExample ? null,
       settingsDefaultText ? null,
       extraPackages ? [ ],
-      memoryDenyWriteExecute ? false,
       extraAssertions ? [ ],
       extraWarnings ? [ ],
       meta,
@@ -691,7 +706,6 @@ let
                 executable
                 description
                 extraPackages
-                memoryDenyWriteExecute
                 extraAssertions
                 extraWarnings
                 ;
diff --git a/nixos/modules/services/matrix/mautrix/meta.nix b/nixos/modules/services/matrix/mautrix/meta.nix
index 6c52cfc10e4f..fbabc1027a29 100644
--- a/nixos/modules/services/matrix/mautrix/meta.nix
+++ b/nixos/modules/services/matrix/mautrix/meta.nix
@@ -163,7 +163,6 @@ in
               executable = executableForMode instanceCfg.settings.network.mode;
               description = "Mautrix-Meta bridge (${name})";
               optionPath = "services.mautrix-meta.instances.${name}";
-              memoryDenyWriteExecute = true;
               extraAssertions = [
                 {
                   assertion = builtins.elem instanceCfg.settings.network.mode [
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
index 5bd49a6d2594..e80ec8c889de 100644
--- a/nixos/tests/matrix/mautrix.nix
+++ b/nixos/tests/matrix/mautrix.nix
@@ -52,7 +52,7 @@ in
           MAUTRIX_${lib.toUpper bridgeType}_BRIDGE_LOGIN_SHARED_SECRET=as_token:double-puppet-test-secret
           TELEGRAM_API_ID=123456
           TELEGRAM_API_HASH=0123456789abcdef0123456789abcdef
-          TGCFG_APPSERVICE__PORT=29317
+          TGCFG_APPSERVICE__PORT_FILE=${pkgs.writeText "mautrix-test-port" "29317\n"}
         '')
       ]
       ++ lib.optional (bridgeType == "whatsapp") rotationEnv;
@@ -76,6 +76,33 @@ in
       };
     };
 
+    systemd.services.${unit}.serviceConfig.ExecStartPost = [
+      (lib.escapeShellArgs [
+        "${pkgs.ffmpeg-headless}/bin/ffmpeg"
+        "-v"
+        "error"
+        "-f"
+        "lavfi"
+        "-i"
+        "color=size=16x16:duration=0.1"
+        "-frames:v"
+        "1"
+        "-f"
+        "null"
+        "-"
+      ])
+    ]
+    ++ lib.optional (bridgeType == "telegram") (
+      lib.escapeShellArgs [
+        "${lib.getExe pkgs.lottieconverter}"
+        "${pkgs.writeText "mautrix-test.lottie.json" ''{"v":"5.7.4","fr":30,"ip":0,"op":10,"w":16,"h":16,"nm":"Comp 1","ddd":0,"assets":[],"layers":[]}''}"
+        "-"
+        "gif"
+        "16x16"
+        "10"
+      ]
+    );
+
     systemd.tmpfiles.rules =
       lib.optionals (bridgeType == "signal") [
         "d ${dataDir} 0750 ${unit} ${unit} -"
@@ -147,6 +174,36 @@ in
           assert as_token and hs_token
           ping_bridge()
 
+      with subtest("systemd sandboxing"):
+          assert machine.succeed("systemctl show -p PrivateNetwork --value ${unit}-registration.service").strip() == "yes"
+          assert machine.succeed("systemctl show -p PrivateNetwork --value ${unit}.service").strip() == "no"
+          registration_hardening = machine.succeed(
+              "systemctl show ${unit}-registration.service -p CapabilityBoundingSet -p ProtectProc "
+              "-p ProcSubset -p RemoveIPC -p RestrictAddressFamilies -p RestrictNamespaces"
+          ).splitlines()
+          expected_registration_hardening = [
+              "CapabilityBoundingSet=",
+              "ProtectProc=invisible",
+              "ProcSubset=pid",
+              "RemoveIPC=yes",
+              "RestrictAddressFamilies=AF_UNIX",
+              "RestrictNamespaces=yes",
+          ]
+          assert all(line in registration_hardening for line in expected_registration_hardening), registration_hardening
+          daemon_hardening = machine.succeed(
+              "systemctl show ${unit}.service -p MemoryDenyWriteExecute -p ProtectProc -p ProcSubset -p RemoveIPC "
+              "-p RestrictAddressFamilies -p RestrictNamespaces"
+          ).splitlines()
+          expected_daemon_hardening = [
+              "MemoryDenyWriteExecute=yes",
+              "ProtectProc=invisible",
+              "ProcSubset=pid",
+              "RemoveIPC=yes",
+              "RestrictAddressFamilies=AF_INET AF_INET6 AF_UNIX",
+              "RestrictNamespaces=yes",
+          ]
+          assert all(line in daemon_hardening for line in expected_daemon_hardening), daemon_hardening
+
       with subtest("tokens, environment files, and registration permissions"):
           registration = json.loads(machine.succeed("yq . ${registrationFile}"))
           assert registration["as_token"] == as_token
@@ -163,7 +220,7 @@ in
           pid = machine.succeed("systemctl show -p MainPID --value ${unit}.service").strip()
           env_entries = f"tr '\\0' '\\n' </proc/{pid}/environ"
           if "${bridgeType}" == "telegram":
-              machine.succeed(env_entries + " | grep -q '^TGCFG_APPSERVICE__PORT=29317$'")
+              machine.succeed(env_entries + " | grep -q '^TGCFG_APPSERVICE__PORT_FILE='")
           else:
               machine.fail(env_entries + " | grep -q '^BOT_DISPLAYNAME='")
               machine.fail(env_entries + " | grep -q '^MAUTRIX_.*BRIDGE_LOGIN_SHARED_SECRET='")
