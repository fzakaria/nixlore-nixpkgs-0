From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-sysusers: add packages option
Date: Sun, 28 Jun 2026 00:04:34 +0000
Message-ID: <536151.patch.554faaefdb7a@nixpkgs.nixlore.dev>
In-Reply-To: <536151@nixpkgs.nixlore.dev>
References: <536151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536151/commits/554faaefdb7ae5a65e1b787fd481dd6911d73cb6
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows packages to place files in /etc/sysusers.d,
analogous to the options `systemd.packages` and `systemd.tmpfiles.packages`.
---
 .../modules/system/boot/systemd/sysusers.nix  | 22 +++++++++++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/systemd-sysusers-packages.nix     | 35 +++++++++++++++++++
 3 files changed, 57 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/systemd-sysusers-packages.nix

diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
index daac975e1c96..7edef2b28313 100644
--- a/nixos/modules/system/boot/systemd/sysusers.nix
+++ b/nixos/modules/system/boot/systemd/sysusers.nix
@@ -45,6 +45,11 @@ let
     )}
   '';
 
+  sysusersDir = pkgs.symlinkJoin {
+    name = "sysusers.d";
+    paths = [ sysusersConfig ] ++ map (p: p + "/lib/sysusers.d") cfg.packages;
+  };
+
   immutableEtc = config.system.etc.overlay.enable && !config.system.etc.overlay.mutable;
   # The location of the password files when using an immutable /etc.
   immutablePasswordFilesLocation = "/var/lib/nixos/etc";
@@ -77,6 +82,21 @@ in
       };
     };
 
+    systemd.sysusers.packages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      apply = map lib.getLib;
+      description = ''
+        List of packages containing {command}`systemd-sysusers` rules.
+
+        All files in {file}`«pkg»/lib/sysusers.d` will be included.
+
+        If a {file}`lib` output is available, rules are searched there and only there.
+        If there is no {file}`lib` output it will fall back to {file}`out`
+        and if that does not exist either, the default output will be used.
+      '';
+    };
+
   };
 
   config = lib.mkIf cfg.enable {
@@ -184,7 +204,7 @@ in
 
     environment.etc = lib.mkMerge [
       {
-        "sysusers.d".source = sysusersConfig;
+        "sysusers.d".source = sysusersDir;
       }
 
       # Statically create the symlinks to immutablePasswordFilesLocation when
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6a1c6f8e1065..af9629e17aaa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1705,6 +1705,7 @@ in
   systemd-sysupdate = runTest ./systemd-sysupdate.nix;
   systemd-sysusers-immutable = runTest ./systemd-sysusers-immutable.nix;
   systemd-sysusers-mutable = runTest ./systemd-sysusers-mutable.nix;
+  systemd-sysusers-packages = runTest ./systemd-sysusers-packages.nix;
   systemd-sysusers-password-option-override-ordering = runTest ./systemd-sysusers-password-option-override-ordering.nix;
   systemd-timesyncd = runTest ./systemd-timesyncd.nix;
   systemd-timesyncd-nscd-dnssec = runTest ./systemd-timesyncd-nscd-dnssec.nix;
diff --git a/nixos/tests/systemd-sysusers-packages.nix b/nixos/tests/systemd-sysusers-packages.nix
new file mode 100644
index 000000000000..d3218678dd02
--- /dev/null
+++ b/nixos/tests/systemd-sysusers-packages.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "systemd-sysusers-packages";
+  meta.maintainers = with lib.maintainers; [ haansn08 ];
+
+  nodes.machine = {
+    systemd.sysusers.enable = true;
+    systemd.sysusers.packages = [
+
+      (pkgs.writeTextDir "/lib/sysusers.d/test1.conf" ''
+        u! test1 - "test1 system user"
+        g test1group - -
+      '')
+
+      (pkgs.writeTextDir "/lib/sysusers.d/test2.conf" ''
+        u! test2 - "test2 system user"
+      '')
+
+    ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("systemd-sysusers.service")
+
+    with subtest("specified users and groups do exist"):
+      assert machine.succeed("userdbctl user test1")
+      assert machine.succeed("userdbctl user test2")
+      assert machine.succeed("userdbctl group test1group")
+  '';
+}
