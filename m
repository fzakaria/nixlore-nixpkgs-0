From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixosTests.backrest-modular: init
Date: Sun, 12 Jul 2026 11:33:23 +0000
Message-ID: <541020.patch.7139f9d95006@nixpkgs.nixlore.dev>
In-Reply-To: <541020@nixpkgs.nixlore.dev>
References: <541020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020/commits/7139f9d95006ba8906d9e19bb76ad61403bd9a7d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/backrest/config.json         | 22 +++++++++++++
 nixos/tests/backrest/modular-service.nix | 42 ++++++++++++++++++++++++
 pkgs/by-name/ba/backrest/package.nix     |  4 +++
 4 files changed, 69 insertions(+)
 create mode 100644 nixos/tests/backrest/config.json
 create mode 100644 nixos/tests/backrest/modular-service.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d480c9263a77..c4d83bf84499 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -268,6 +268,7 @@ in
   ax25 = runTest ./ax25.nix;
   ayatana-indicators = runTest ./ayatana-indicators.nix;
   babeld = runTest ./babeld.nix;
+  backrest-modular = runTest ./backrest/modular-service.nix;
   bazarr = runTest ./bazarr.nix;
   bcache = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./bcache.nix;
   bcachefs = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./bcachefs.nix;
diff --git a/nixos/tests/backrest/config.json b/nixos/tests/backrest/config.json
new file mode 100644
index 000000000000..399d45d64362
--- /dev/null
+++ b/nixos/tests/backrest/config.json
@@ -0,0 +1,22 @@
+{
+    "version": 6,
+    "instance": "nixos-test",
+    "repos": [
+        {
+            "id": "local-repo",
+            "uri": "/var/lib/backrest/restic-repo",
+            "password": "testpass",
+            "prunePolicy": {},
+            "auto_initialize": true
+        }
+    ],
+    "plans": [
+        {
+            "id": "test-backup",
+            "repo": "local-repo",
+            "paths": [
+                "/srv/backup-source"
+            ]
+        }
+    ]
+}
diff --git a/nixos/tests/backrest/modular-service.nix b/nixos/tests/backrest/modular-service.nix
new file mode 100644
index 000000000000..d7fa33569d1c
--- /dev/null
+++ b/nixos/tests/backrest/modular-service.nix
@@ -0,0 +1,42 @@
+{ lib, hostPkgs, ... }:
+{
+  _class = "nixosTest";
+  name = "backrest-modular";
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      system.services.backrest = {
+        imports = [ pkgs.backrest.services.default ];
+        backrest = {
+          address = "0.0.0.0";
+          configPath = "/var/lib/backrest/config.json";
+        };
+      };
+
+      systemd.services.backrest.preStart = ''
+        mkdir -p /var/lib/backrest
+        cp ${./config.json} /var/lib/backrest/config.json
+        chmod 644 /var/lib/backrest/config.json
+      '';
+      networking.firewall.allowedTCPPorts = [ 9898 ];
+    };
+
+  testScript = /* py */ ''
+    machine.succeed("mkdir -p /srv/backup-source")
+    machine.succeed("echo 'important backup data' > /srv/backup-source/data.txt")
+    machine.succeed("echo 'testpass' > /srv/restic-password")
+
+    machine.start_job("backrest.service")
+    machine.wait_for_unit("backrest.service")
+    machine.wait_for_open_port(9898)
+
+    machine.succeed("curl -fsS http://localhost:9898")
+
+    # Trigger a backup manually via the API and wait for it to complete
+    machine.succeed("curl -fsS -X POST -H 'Content-Type: application/json' -d '{\"value\": \"test-backup\"}' http://localhost:9898/v1.Backrest/Backup")
+
+    machine.succeed("${hostPkgs.restic}/bin/restic -r /var/lib/backrest/restic-repo --password-file /srv/restic-password ls latest | grep -q data.txt")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ phanirithvij ];
+}
diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 738b46aecf20..f3a15f223d22 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -17,6 +17,7 @@
   versionCheckHook,
   nix-update-script,
   _experimental-update-script-combinators,
+  nixosTests,
 }:
 let
   pnpm = pnpm_11;
@@ -194,6 +195,9 @@ buildGoModule (finalAttrs: {
       })
       ./update-inlang-plugins.sh
     ];
+    tests = {
+      inherit (nixosTests) backrest-modular;
+    };
     services.default = {
       imports = [ (lib.modules.importApply ./service.nix { }) ];
       backrest.package = finalAttrs.finalPackage;
