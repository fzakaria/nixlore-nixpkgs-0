From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/udev: Add `rules` attrset option
Date: Tue, 17 Nov 2026 20:01:02 +0000
Message-ID: <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
In-Reply-To: <589625@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625/commits/7ac7ee9f0449e96e7037baf5b45758d751bd22da
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For easy composition and priority of rules.

Co-Authored-By: Tristan Daniël Maat <tm@tlater.net>
---
 nixos/modules/services/hardware/udev.nix | 39 ++++++++++++++------
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/services-udev-rules.nix      | 45 ++++++++++++++++++++++++
 3 files changed, 75 insertions(+), 10 deletions(-)
 create mode 100644 nixos/tests/services-udev-rules.nix

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index fc7c7d02317f..aafc705a5ca3 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -10,12 +10,6 @@ let
 
   cfg = config.services.udev;
 
-  extraUdevRules = pkgs.writeTextFile {
-    name = "extra-udev-rules";
-    text = cfg.extraRules;
-    destination = "/etc/udev/rules.d/99-local.rules";
-  };
-
   extraHwdbFile = pkgs.writeTextFile {
     name = "extra-hwdb-file";
     text = cfg.extraHwdb;
@@ -266,6 +260,22 @@ in
         '';
       };
 
+      rules = lib.mkOption {
+        default = { };
+        description = ''
+          Additional {command}`udev` rules in {command}`<name> = <text>` format.
+          The text will be written into {file}`/etc/udev/rules.d/<name>.rules`.
+        '';
+        example = lib.literalExpression ''
+          {
+            "99-backup-on-plugin" = '''
+              SUBSYSTEM=="usb", ATTRS{idVendor}=="0fa9", ATTRS{idProduct}=="fa01", SYSTEMD_USER_WANTS="backup.service"
+            ''';
+          }
+        '';
+        type = lib.types.attrsOf lib.types.lines;
+      };
+
       extraRules = lib.mkOption {
         default = "";
         example = ''
@@ -406,7 +416,6 @@ in
   ###### implementation
 
   config = lib.mkIf cfg.enable {
-
     assertions = [
       {
         assertion =
@@ -426,13 +435,23 @@ in
       }
     ];
 
-    services.udev.extraRules = nixosRules;
+    services.udev.rules."99-local" = lib.mkMerge [
+      nixosRules
+      cfg.extraRules
+    ];
 
     services.udev.packages = [
       config.systemd.package
-      extraUdevRules
       extraHwdbFile
-    ];
+    ]
+    ++ lib.mapAttrsToList (
+      name: text:
+      pkgs.writeTextFile {
+        inherit name;
+        inherit text;
+        destination = "/lib/udev/rules.d/${name}.rules";
+      }
+    ) cfg.rules;
 
     services.udev.path = [
       pkgs.coreutils
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 665615ca3806..8746a3492e66 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1691,6 +1691,7 @@ in
   selfoss = runTest ./selfoss.nix;
   send = runTest ./send.nix;
   service-runner = runTest ./service-runner.nix;
+  services-udev-rules = runTest ./services-udev-rules.nix;
   servo = runTest ./servo.nix;
   sftpgo = runTest ./sftpgo.nix;
   sfxr-qt = runTest ./sfxr-qt.nix;
diff --git a/nixos/tests/services-udev-rules.nix b/nixos/tests/services-udev-rules.nix
new file mode 100644
index 000000000000..5babf8b39bef
--- /dev/null
+++ b/nixos/tests/services-udev-rules.nix
@@ -0,0 +1,45 @@
+{ lib, ... }:
+{
+  name = "services-udev-rules";
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      l0b0
+    ];
+  };
+
+  nodes.machine = {
+    config.services.udev = {
+      rules = {
+        "00-high-prio" = ''
+          # high prio content
+        '';
+        "99-custom" = ''
+          # low prio content
+        '';
+        "99-local" = ''
+          # rules attrset content
+        '';
+      };
+      extraRules = ''
+        # extraRules string content
+      '';
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("Puts services.udev.rules exact content in named files"):
+      high_prio_contents = machine.succeed("cat /etc/udev/rules.d/00-high-prio.rules")
+      assert '# high prio content\n' == high_prio_contents
+
+      low_prio_contents = machine.succeed("cat /etc/udev/rules.d/99-custom.rules")
+      assert '# low prio content\n' == low_prio_contents
+
+    with subtest("Merges services.udev.rules and extraRules"):
+      local_content = machine.succeed("cat /etc/udev/rules.d/99-local.rules")
+      assert '# rules attrset content\n' in local_content
+      assert '# extraRules string content\n' in local_content
+  '';
+}
