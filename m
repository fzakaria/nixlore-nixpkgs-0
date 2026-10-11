From: "MrQubo" <v06d7irhc@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tmp: add setting `boot.tmp.perUser`
Date: Sun, 11 Oct 2026 19:52:09 +0000
Message-ID: <572933.patch.13d82d2ba1fb@nixpkgs.nixlore.dev>
In-Reply-To: <572933@nixpkgs.nixlore.dev>
References: <572933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572933/commits/13d82d2ba1fba346949c136204a59dcd6da3a062
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add per-user tmp directories `/tmp/user/<uid>`.

Implemented using pam module pam_tmpdir. It sets TMPDIR env variable and
creates `/tmp/user/<uid>` directory.

pam_tmpdir package was modified so the module calls suid binary on
nixos, instead of unprivileged binary from nix store.
---
 doc/release-notes/rl-2611.section.md          |  3 +
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/security/pam.nix                |  6 ++
 nixos/modules/system/boot/tmp.nix             | 47 ++++++++++++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/pam/pam-tmpdir.nix                | 70 +++++++++++++++++++
 pkgs/by-name/pa/pam_tmpdir/package.nix        | 10 ++-
 7 files changed, 136 insertions(+), 3 deletions(-)
 create mode 100644 nixos/tests/pam/pam-tmpdir.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index b0e6bbab75b6..9a782e193998 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -106,6 +106,9 @@
 
 - `keycloak.plugins.scim-for-keycloak` has been removed. The upstream open-source project is [end-of-life](https://github.com/Captain-P-Goldfish/scim-for-keycloak) and its last release targets Keycloak 20, which is incompatible with the packaged Keycloak.
 
+- PAM module `pam_tmpdir.so` of `pam_tmpdir` package now calls `/run/wrappers/bin/pam-tmpdir-helper`.
+  This package should now only be used on NixOS via `boot.tmp.perUser` option.
+
 - `keycloak.plugins.scim-keycloak-user-storage-spi` has been removed. Upstream has moved the plugin into Keycloak itself as the experimental `ipatuura` federation provider and no longer maintains the standalone repository.
 
 - `services.mysql` now sets `root@localhost` authentication to `auth_socket` when used with `mysql` or `percona-server`.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 7427d7232f42..676d3a5fe99c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -56,6 +56,8 @@
 
 - [Nezha](https://github.com/nezhahq/nezha), a self-hosted, lightweight server and website monitoring and O&M tool. Available as [services.nezha](#opt-services.nezha.enable).
 
+- [pam-tmpdir](https://packages.debian.org/sid/admin/libpam-tmpdir), PAM module for per-user temporary directories. Available as [boot.tmp.perUser](#opt-boot.tmp.perUser).
+
 - [Noctalia](https://noctalia.dev), a sleek and customizable desktop shell crafted for Wayland. Available as [programs.noctalia](#opt-programs.noctalia.enable).
 
 - [Watt](https://github.com/NotAShelf/watt), a CPU frequency and power management daemon for Linux. Available as [services.watt](#opt-services.watt.enable).
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index fb3be94e3b1f..bd9cd0facd90 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1537,6 +1537,12 @@ let
                   readenv = 0;
                 };
               }
+              {
+                name = "tmpdir";
+                enable = cfg.setEnvironment && config.boot.tmp.perUser;
+                control = "required";
+                modulePath = "${pkgs.pam_tmpdir}/lib/security/pam_tmpdir.so";
+              }
               {
                 name = "unix";
                 control = "required";
diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index c8286979ff41..0ef7e7e66bd8 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -1,4 +1,9 @@
-{ config, lib, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   cfg = config.boot.tmp;
 in
@@ -60,10 +65,43 @@ in
           :::
         '';
       };
+
+      perUser = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Create per-user directories in {file}`/tmp/user/<uid>` and set
+          {env}`TMPDIR` env variable.
+
+          Many programs use {env}`TMPDIR` for storing temporary files. Not all
+          of them are good at securing the permissions of those files.
+          libpam-tmpdir sets {env}`TMPDIR` for PAM sessions and sets the
+          permissions quite tight. This helps system security by having an
+          extra layer of security, making such symlink attacks and other
+          {file}`/tmp` based attacks harder or impossible.
+
+          ::: {.note}
+          Creation of per-user directory is tied to setting {env}`TMPDIR`. If
+          {option}`security.pam.services.<name>.setEnvironment` is disabled for
+          all PAM services in a login chain, directory won't be created.
+          :::
+        '';
+      };
     };
   };
 
   config = {
+    assertions = [
+      {
+        assertion = cfg.perUser -> config.security.enableWrappers;
+        message = "Per-user tmp directories module requires security wrappers";
+      }
+      {
+        assertion = cfg.perUser -> config.security.pam.enable;
+        message = "Per-user tmp directories module requires PAM";
+      }
+    ];
+
     # When changing remember to update /tmp mount in virtualisation/qemu-vm.nix
     systemd.mounts = lib.mkIf cfg.useTmpfs [
       {
@@ -83,5 +121,12 @@ in
     ];
 
     systemd.tmpfiles.rules = lib.optional cfg.cleanOnBoot "D! /tmp 1777 root root";
+
+    security.wrappers.pam-tmpdir-helper = lib.mkIf cfg.perUser {
+      owner = "root";
+      group = "root";
+      setuid = true;
+      source = "${pkgs.pam_tmpdir}/libexec/pam-tmpdir/pam-tmpdir-helper";
+    };
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5b2eb1e4fc9d..3ac7a5a1653c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1436,6 +1436,7 @@ in
   pam-lastlog = runTest ./pam/pam-lastlog.nix;
   pam-oath-login = runTest ./pam/pam-oath-login.nix;
   pam-pgsql = runTest ./pam/pam-pgsql.nix;
+  pam-tmpdir = runTest ./pam/pam-tmpdir.nix;
   pam-u2f = runTest ./pam/pam-u2f.nix;
   pam-u2f-polkit = runTest ./pam/pam-u2f-polkit.nix;
   pam-ussh = runTest ./pam/pam-ussh.nix;
diff --git a/nixos/tests/pam/pam-tmpdir.nix b/nixos/tests/pam/pam-tmpdir.nix
new file mode 100644
index 000000000000..0d458ee4d378
--- /dev/null
+++ b/nixos/tests/pam/pam-tmpdir.nix
@@ -0,0 +1,70 @@
+{ lib, ... }:
+{
+  name = "pam-tmpdir";
+  meta.maintainers = with lib.maintainers; [ MrQubo ];
+
+  nodes.machine = {
+    config.users.users = {
+      alice = {
+        isNormalUser = true;
+        uid = 1000;
+      };
+      bob = {
+        isNormalUser = true;
+        uid = 1001;
+      };
+    };
+    config.boot.tmp.perUser = true;
+  };
+
+  testScript =
+    # python
+    ''
+      # Looks like root shell for commands run directly with `.succeed()` doesn't go through PAM.
+      with subtest("root: directory exists"):
+          machine.succeed("su root -c 'stat /tmp/user/0'")
+      with subtest("root: $TMPDIR set"):
+          tmpdir = machine.succeed("su root -c 'printf %s $TMPDIR'")
+          assert tmpdir == "/tmp/user/0", f'{tmpdir = }'
+
+      with subtest("user login with su: directory exists and accessible"):
+          machine.succeed("su alice -c 'stat /tmp/user/1000'")
+      with subtest("user login with su: $TMPDIR set"):
+          tmpdir = machine.succeed("su alice -c 'printf %s $TMPDIR'")
+          assert tmpdir == "/tmp/user/1000", f'{tmpdir = }'
+
+      with subtest("user login with runuser -l: directory exists and accessible"):
+          machine.succeed("runuser bob -l -- -c 'stat /tmp/user/1001'")
+      with subtest("user login with runuser -l: $TMPDIR set"):
+          tmpdir = machine.succeed("runuser bob -l -c 'printf %s $TMPDIR'")
+          assert tmpdir == "/tmp/user/1001", f'{tmpdir = }'
+
+      with subtest("user can list /tmp/user/1000"):
+          machine.succeed('runuser -u alice -- ls /tmp/user/1000')
+      with subtest("user cannot list /tmp/user"):
+          machine.fail('runuser -u alice -- ls /tmp/user')
+      with subtest("user cannot list /tmp/user/0"):
+          machine.fail('runuser -u alice -- ls /tmp/user/0')
+      with subtest("user cannot list /tmp/user/1001"):
+          machine.fail('runuser -u alice -- ls /tmp/user/1001')
+
+      with subtest("user cannot write to /tmp/user"):
+          machine.fail('runuser -u alice -- mkdir /tmp/user/1900')
+
+      with subtest("user can write to /tmp/user/1000"):
+          machine.succeed('runuser -u alice -- touch /tmp/user/1000/pam_tmpdir-nixos_test')
+      with subtest("user cannot write to /tmp/user/0"):
+          machine.fail('runuser -u alice -- touch /tmp/user/0/pam_tmpdir-nixos_test')
+      with subtest("user cannot write to /tmp/user/1001"):
+          machine.fail('runuser -u alice -- touch /tmp/user/1001/pam_tmpdir-nixos_test')
+
+      with subtest("user can read from /tmp/user/1000"):
+          machine.succeed('runuser -u alice -- cat /tmp/user/1000/pam_tmpdir-nixos_test')
+      with subtest("user cannot read from /tmp/user/0"):
+          machine.succeed('touch /tmp/user/0/pam_tmpdir-nixos_test')
+          machine.fail('runuser -u alice -- cat /tmp/user/0/pam_tmpdir-nixos_test')
+      with subtest("user cannot read from /tmp/user/1001"):
+          machine.succeed('runuser -u bob -- touch /tmp/user/1001/pam_tmpdir-nixos_test')
+          machine.fail('runuser -u alice -- cat /tmp/user/1001/pam_tmpdir-nixos_test')
+    '';
+}
diff --git a/pkgs/by-name/pa/pam_tmpdir/package.nix b/pkgs/by-name/pa/pam_tmpdir/package.nix
index 5e4908feab5c..320a3c28394d 100644
--- a/pkgs/by-name/pa/pam_tmpdir/package.nix
+++ b/pkgs/by-name/pa/pam_tmpdir/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   autoreconfHook,
   pam,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pam_tmpdir.c \
-      --replace-fail '/usr/libexec/pam-tmpdir/pam-tmpdir-helper' "$out/libexec/pam-tmpdir/pam-tmpdir-helper"
+      --replace-fail /usr/libexec/pam-tmpdir/pam-tmpdir-helper /run/wrappers/bin/pam-tmpdir-helper
 
     # chmod/chown fails on files in /nix/store
     sed -i -E -e '/^\s*(chmod|chown)/d' Makefile.am
@@ -32,12 +33,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.pam-tmpdir = nixosTests.pam-tmpdir;
+
   meta = {
     homepage = "https://tracker.debian.org/pkg/pam-tmpdir";
     description = "PAM module for creating safe per-user temporary directories";
     mainProgram = "pam-tmpdir-helper";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ peterhoeg ];
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      MrQubo
+    ];
     platforms = lib.platforms.linux;
   };
 })
