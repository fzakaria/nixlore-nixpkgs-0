From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/swhkd: add automated test
Date: Tue, 23 Apr 2024 02:35:12 +0000
Message-ID: <306159.patch.9e58d98b5e8b@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159/commits/9e58d98b5e8bc14e81a53e9f4f3244bf90900078
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/services/wayland/swhkd.nix |  2 +-
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/swhkd.nix                    | 30 ++++++++++++++++++++++++
 4 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/swhkd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 32ce0f3ec58d..2bfb1c6b4e9f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1301,6 +1301,7 @@
   ./services/video/unifi-video.nix
   ./services/video/v4l2-relayd.nix
   ./services/wayland/cage.nix
+  ./services/wayland/swhkd.nix
   ./services/web-apps/akkoma.nix
   ./services/web-apps/alps.nix
   ./services/web-apps/anuko-time-tracker.nix
diff --git a/nixos/modules/services/wayland/swhkd.nix b/nixos/modules/services/wayland/swhkd.nix
index 632769504485..a2cbc4e8774f 100644
--- a/nixos/modules/services/wayland/swhkd.nix
+++ b/nixos/modules/services/wayland/swhkd.nix
@@ -15,7 +15,7 @@ in {
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ] ++ [ cfg.package.out ];
     environment.etc."swhkd/swhkdrc".text = cfg.swhkdrc;
     security.polkit.enable = true;
   };
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7d120d6bc09e..4b1297bc5701 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -856,6 +856,7 @@ in {
   swap-partition = handleTest ./swap-partition.nix {};
   swap-random-encryption = handleTest ./swap-random-encryption.nix {};
   sway = handleTest ./sway.nix {};
+  swhkd = runTest ./swhkd.nix;
   switchTest = handleTest ./switch-test.nix {};
   sympa = handleTest ./sympa.nix {};
   syncthing = handleTest ./syncthing.nix {};
diff --git a/nixos/tests/swhkd.nix b/nixos/tests/swhkd.nix
new file mode 100644
index 000000000000..7b6bdc93c95b
--- /dev/null
+++ b/nixos/tests/swhkd.nix
@@ -0,0 +1,30 @@
+{ config, lib, ... }:
+{
+  name = "swhkd";
+  skipTypeCheck = true;
+  skipLint = true;
+  nodes.machine = { config, pkgs, ... }: {
+    services.getty.autologinUser = "root";
+    services.swhkd.enable = true;
+    services.swhkd.swhkdrc = ''
+escape
+  touch /tmp/escape-pressed
+'';
+    programs.bash.loginShellInit = ''
+echo login script run as $USER
+swhks &
+pkexec swhkd &
+'';
+  };
+
+  testScript = ''
+    import time
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_until_succeeds("pgrep swhkd", timeout=12)
+    time.sleep(4)
+    machine.send_key("esc")
+    machine.wait_for_file("/tmp/escape-pressed")
+    machine.shutdown()
+  '';
+}
