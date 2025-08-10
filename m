From: "Score_Under" <seejay.11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/display-managers: test xprofile runs only once
Date: Sun, 10 Aug 2025 01:31:31 +0000
Message-ID: <432404.patch.e935d551228b@nixpkgs.nixlore.dev>
In-Reply-To: <432404@nixpkgs.nixlore.dev>
References: <432404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432404/commits/e935d551228b7cc078dd1c10e3710fb804ff7a95
X-GitHub-Login: ScoreUnder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test currently fails, which is what needs fixing.
---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/display-managers.nix | 67 ++++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 nixos/tests/display-managers.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 56c496713f21..9fb42904c55a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -463,6 +463,7 @@ in
     imports = [ ./discourse.nix ];
     _module.args.package = pkgs.discourseAllPlugins;
   };
+  display-managers = runTest ./display-managers.nix;
   dnscrypt-proxy = runTestOn [ "x86_64-linux" ] ./dnscrypt-proxy.nix;
   dnsdist = import ./dnsdist.nix { inherit pkgs runTest; };
   doas = runTest ./doas.nix;
diff --git a/nixos/tests/display-managers.nix b/nixos/tests/display-managers.nix
new file mode 100644
index 000000000000..ce05edc9c02d
--- /dev/null
+++ b/nixos/tests/display-managers.nix
@@ -0,0 +1,67 @@
+{ pkgs, ... }:
+{
+  name = "display-managers";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [
+        ./common/user-account.nix
+      ];
+
+      services = {
+        xserver = {
+          enable = true;
+          windowManager.icewm.enable = true;
+          displayManager.lightdm.enable = true;
+        };
+        displayManager = {
+          enable = true;
+          autoLogin.user = "alice";
+          defaultSession = "none+icewm";
+        };
+      };
+
+      systemd.services."give-alice-an-xprofile" = {
+        description = "Write out Alice's .xprofile before x11 starts";
+        wantedBy = [ "graphical.target" ];
+        before = [ "display-manager.service" ];
+        serviceConfig = {
+          User = "alice";
+          Type = "oneshot";
+        };
+        script = ''
+          printf "%s\n" "echo xprofile has been executed once | ${pkgs.systemd}/bin/systemd-cat -p crit" > ~alice/.xprofile
+        '';
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      user = nodes.machine.users.users.alice;
+    in
+    ''
+      start_all()
+      machine.wait_for_x()
+
+      machine.wait_for_file("${user.home}/.Xauthority")
+      machine.succeed("xauth merge ${user.home}/.Xauthority")
+
+      machine.wait_for_window("^IceWM ")
+
+      # Look for our xprofile sentinel message in the logs
+      our_sentinel = "xprofile has been executed once"
+      log_contents = machine.succeed(f"journalctl --no-pager --boot --grep='{our_sentinel}'").strip()
+
+      # Do we have multiple lines in here?
+      num_lines = sum(1 for line in log_contents.split("\n")
+                      if our_sentinel in line)
+
+      assert num_lines != 0, "xprofile doesn't appear to have run"  # should result in command above failing anyway, but can't hurt to check
+      assert num_lines == 1, "xprofile appears to have run multiple times"
+    '';
+}
