From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/gnome-keyring: start the daemon through its systemd socket
Date: Wed, 11 Nov 2026 13:00:28 +0000
Message-ID: <586703.patch.48235d3a8c96@nixpkgs.nixlore.dev>
In-Reply-To: <586703@nixpkgs.nixlore.dev>
References: <586703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586703/commits/48235d3a8c961056678121eee5fa71499727e5d8
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pam_gnome_keyring starts a `--login` daemon when no control socket
exists. That daemon exits after 120 seconds unless a client sends it
`--start`. Only the XDG autostart entries or a first Secret Service
client send it. Without either, the unlocked daemon exits, and the next
client starts a fresh daemon with the login keyring locked
(https://github.com/NixOS/nixpkgs/issues/504370).

Enable the upstream socket. pam_gnome_keyring then finds the control
socket, activates the regular daemon through it, and unlocks the
keyring. No `--login` daemon and no timeout are involved.

A restarted daemon never receives the login password, so a switch must
not restart it. Set restartIfChanged = false on the service. A daemon
that pam_gnome_keyring started before a switch owns the control path
and unlinks it on exit. Start the socket only when the path does not
exist, and bind the service to the socket so that the service cannot
create the path itself. Set RemoveOnStop so that a stopped socket
leaves no file to block its next start.

The test covers the PAM unlock, a session `--start`, a switch that
changes the unit, logout, the next login, a PAM-started daemon that
owns the path, and D-Bus activation without a PAM unlock.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |   7 +
 .../services/desktops/gnome/gnome-keyring.nix |  18 +++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/gnome-keyring.nix                 | 146 ++++++++++++++++++
 pkgs/by-name/gn/gnome-keyring/package.nix     |   4 +
 5 files changed, 176 insertions(+)
 create mode 100644 nixos/tests/gnome-keyring.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3c14c6745a47..564006af550c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -560,6 +560,13 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [`services.gnome.gnome-keyring`](#opt-services.gnome.gnome-keyring.enable) starts `gnome-keyring-daemon` through its systemd user socket, and `pam_gnome_keyring` unlocks the login keyring in that daemon at login.
+  Previously, `pam_gnome_keyring` started its own daemon, which exited two minutes after login unless the session sent it `gnome-keyring-daemon --start`.
+  In sessions without XDG autostart entries, such as i3, the login keyring was then locked unless a Secret Service client connected within those two minutes.
+
+  After a switch, running sessions keep the daemon that `pam_gnome_keyring` started.
+  The socket starts once that daemon has exited, when the user manager next starts or at a later switch.
+
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
index 1987c3d328b1..f2596a35c29b 100644
--- a/nixos/modules/services/desktops/gnome/gnome-keyring.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
@@ -33,6 +33,24 @@ in
       pkgs.gcr_3
     ];
 
+    # pam_gnome_keyring unlocks the socket-activated daemon instead of starting
+    # a `--login` daemon, which exits unless the session initializes it in time.
+    systemd.packages = [ pkgs.gnome-keyring ];
+    systemd.user.sockets.gnome-keyring-daemon = {
+      wantedBy = [ "sockets.target" ];
+      # A daemon that pam_gnome_keyring started before a switch owns the path and
+      # unlinks it on exit.
+      unitConfig.ConditionPathExists = "!%t/keyring/control";
+      # Otherwise the leftover socket file trips the condition above on the next start.
+      socketConfig.RemoveOnStop = true;
+    };
+    systemd.user.services.gnome-keyring-daemon = {
+      # A restart replaces the unlocked daemon with one that never received the password.
+      restartIfChanged = false;
+      # Without the socket's file descriptor the daemon binds the path itself.
+      unitConfig.BindsTo = [ "gnome-keyring-daemon.socket" ];
+    };
+
     xdg.portal.extraPortals = [ pkgs.gnome-keyring ];
 
     security.pam.services.login.enableGnomeKeyring = true;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f9d855cc42f..0020d1a02099 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -767,6 +767,7 @@ in
   gnome = runTest ./gnome.nix;
   gnome-extensions = runTest ./gnome-extensions.nix;
   gnome-flashback = runTest ./gnome-flashback.nix;
+  gnome-keyring = runTest ./gnome-keyring.nix;
   gns3-server = runTest ./gns3-server.nix;
   gnupg = runTest ./gnupg.nix;
   go-camo = runTest ./go-camo.nix;
diff --git a/nixos/tests/gnome-keyring.nix b/nixos/tests/gnome-keyring.nix
new file mode 100644
index 000000000000..292dc19434d8
--- /dev/null
+++ b/nixos/tests/gnome-keyring.nix
@@ -0,0 +1,146 @@
+{ lib, ... }:
+{
+  name = "gnome-keyring";
+  meta.teams = [ lib.teams.gnome ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [ ./common/user-account.nix ];
+
+      services.gnome.gnome-keyring.enable = true;
+      environment.systemPackages = [ pkgs.libsecret ];
+
+      specialisation.changed-unit.configuration = {
+        systemd.user.services.gnome-keyring-daemon.environment.NIXOS_TEST_CHANGE = "1";
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      user = nodes.machine.users.users.alice;
+    in
+    ''
+      import shlex
+
+      uid = ${toString user.uid}
+
+      def as_user(name, command):
+          user_id = machine.succeed(f"id -u {name}").strip()
+          env = f"export XDG_RUNTIME_DIR=/run/user/{user_id} DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/{user_id}/bus;"
+          return machine.succeed(f"su - {name} -c {shlex.quote(f'{env} {command}')}")
+
+      def as_alice(command):
+          return as_user("${user.name}", command)
+
+      def login(tty):
+          machine.wait_until_tty_matches(tty, "login: ")
+          machine.send_chars("${user.name}\n")
+          machine.wait_until_tty_matches(tty, "Password: ")
+          machine.send_chars("${user.password}\n")
+          machine.wait_until_succeeds(f"pgrep -u ${user.name} -t tty{tty} bash")
+
+      def daemons(name="${user.name}"):
+          return machine.succeed(f"ps -u {name} -o args= | grep '[g]nome-keyring-daemon' || true").splitlines()
+
+      def unit_property(prop, unit):
+          return machine.succeed(
+              f"systemctl --user -M ${user.name}@ show --property={prop} --value {unit}"
+          ).strip()
+
+      def assert_unlocked():
+          locked = as_alice(
+              "busctl --user get-property org.freedesktop.secrets"
+              " /org/freedesktop/secrets/collection/login"
+              " org.freedesktop.Secret.Collection Locked"
+          )
+          assert locked.strip() == "b false", f"login keyring is locked: {locked!r}"
+
+      def assert_secret_readable():
+          assert as_alice("timeout 30 secret-tool lookup service nixos-test") == "hunter2"
+
+      machine.wait_for_unit("multi-user.target")
+
+      with subtest("PAM unlocks the socket-activated daemon at login"):
+          login("1")
+          machine.wait_for_unit("gnome-keyring-daemon.service", "${user.name}")
+          assert len(daemons()) == 1, f"expected one daemon: {daemons()}"
+          assert_unlocked()
+          as_alice("printf hunter2 | timeout 30 secret-tool store --label=test service nixos-test")
+          assert_secret_readable()
+
+      with subtest("A session --start initializes the running daemon"):
+          # GNOME's autostart entries run this once the session is up.
+          output = as_alice("gnome-keyring-daemon --start --components=secrets")
+          assert f"GNOME_KEYRING_CONTROL=/run/user/{uid}/keyring" in output, output
+          assert len(daemons()) == 1, f"expected one daemon: {daemons()}"
+          assert_unlocked()
+
+      with subtest("A switch that changes the unit keeps the unlocked daemon"):
+          pid = unit_property("MainPID", "gnome-keyring-daemon.service")
+          output = machine.succeed(
+              "/run/current-system/specialisation/changed-unit/bin/switch-to-configuration test 2>&1"
+          )
+          assert any(
+              line.startswith("NOT restarting") and "gnome-keyring-daemon.service" in line
+              for line in output.splitlines()
+          ), output
+          new_pid = unit_property("MainPID", "gnome-keyring-daemon.service")
+          assert new_pid == pid, f"the switch replaced daemon {pid} with {new_pid}"
+          assert_unlocked()
+          assert_secret_readable()
+
+      with subtest("The daemon stops with the user manager at logout"):
+          machine.send_chars("exit\n")
+          machine.wait_until_succeeds(
+              f"[ $(systemctl show --property=ActiveState --value user@{uid}.service) = inactive ]"
+          )
+          machine.wait_until_fails("ps -u ${user.name} -o args= | grep '[g]nome-keyring-daemon'")
+
+      with subtest("PAM unlocks the existing login keyring at the next login"):
+          login("1")
+          machine.wait_for_unit("gnome-keyring-daemon.service", "${user.name}")
+          assert len(daemons()) == 1, f"expected one daemon: {daemons()}"
+          assert_unlocked()
+          assert_secret_readable()
+
+      with subtest("The socket does not take over a path owned by a PAM-started daemon"):
+          machine.succeed(
+              "systemctl --user -M ${user.name}@ stop gnome-keyring-daemon.socket gnome-keyring-daemon.service"
+          )
+          machine.wait_until_fails("ps -u ${user.name} -o args= | grep '[g]nome-keyring-daemon'")
+          machine.fail(f"test -e /run/user/{uid}/keyring/control")
+          # No control socket exists, so pam_gnome_keyring starts a --login daemon.
+          machine.send_key("alt-f2")
+          login("2")
+          pam_daemon = machine.succeed("pgrep -u ${user.name} -f -- '--daemonize --login'").strip()
+          machine.succeed("systemctl --user -M ${user.name}@ start gnome-keyring-daemon.socket")
+          state = unit_property("ActiveState", "gnome-keyring-daemon.socket")
+          assert state == "inactive", f"the socket started over the PAM-started daemon: {state}"
+          machine.execute("systemctl --user -M ${user.name}@ start gnome-keyring-daemon.service")
+          state = unit_property("ActiveState", "gnome-keyring-daemon.service")
+          assert state == "inactive", f"the service started over the PAM-started daemon: {state}"
+          # The first Secret Service call D-Bus-activates a --start that initializes it.
+          assert_unlocked()
+          owner = as_alice("busctl --user status org.freedesktop.secrets | grep '^PID='").strip()
+          assert owner == f"PID={pam_daemon}", f"{owner} is not the PAM-started daemon {pam_daemon}"
+
+      with subtest("D-Bus activation without a PAM unlock goes through the socket"):
+          # Lingering starts the user manager without a login, so pam_gnome_keyring never runs.
+          machine.succeed("loginctl enable-linger bob")
+          machine.wait_for_unit(f"user@{machine.succeed('id -u bob').strip()}.service")
+          as_user("bob", "busctl --user call org.freedesktop.secrets /org/freedesktop/secrets"
+                  " org.freedesktop.Secret.Service ReadAlias s default")
+          machine.wait_for_unit("gnome-keyring-daemon.service", "bob")
+          main_pid = machine.succeed(
+              "systemctl --user -M bob@ show --property=MainPID --value gnome-keyring-daemon.service"
+          ).strip()
+          owner = as_user("bob", "busctl --user status org.freedesktop.secrets | grep '^PID='").strip()
+          assert owner == f"PID={main_pid}", f"{owner} does not match the unit's MainPID {main_pid}"
+          # Only D-Bus activation leaves this helper, so the socket was reached through it.
+          machine.succeed("ps -u bob -o args= | grep '[g]nome-keyring-daemon --start --foreground'")
+          others = [d for d in daemons("bob") if "--start" not in d]
+          assert len(others) == 1, f"expected one daemon outside the --start helper: {others}"
+    '';
+}
diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
index 69c576e72531..446954006866 100644
--- a/pkgs/by-name/gn/gnome-keyring/package.nix
+++ b/pkgs/by-name/gn/gnome-keyring/package.nix
@@ -20,6 +20,7 @@
   docbook-xsl-nons,
   docbook_xml_dtd_43,
   gnome,
+  nixosTests,
   useWrappedDaemon ? true,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
@@ -112,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
+    tests = {
+      inherit (nixosTests) gnome-keyring;
+    };
     updateScript = gnome.updateScript {
       packageName = "gnome-keyring";
     };
