From: "tonybanters" <tonybanters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.oxwm: init
Date: Sat, 28 Feb 2026 07:42:10 +0000
Message-ID: <495120.patch.e362d9e6702d@nixpkgs.nixlore.dev>
In-Reply-To: <495120@nixpkgs.nixlore.dev>
References: <495120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495120/commits/e362d9e6702d00eb637b6a0c51d5a03b11184864
X-GitHub-Login: tonybanters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/oxwm.nix      | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 nixos/tests/oxwm.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 109a14676734..343500f195e2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1218,6 +1218,7 @@ in
   owi = runTest ./owi.nix;
   owncast = runTest ./owncast.nix;
   oxidized = handleTest ./oxidized.nix { };
+  oxwm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./oxwm.nix;
   pacemaker = runTest ./pacemaker.nix;
   packagekit = runTest ./packagekit.nix;
   pairdrop = runTest ./web-apps/pairdrop.nix;
diff --git a/nixos/tests/oxwm.nix b/nixos/tests/oxwm.nix
new file mode 100644
index 000000000000..9dbefd747ae0
--- /dev/null
+++ b/nixos/tests/oxwm.nix
@@ -0,0 +1,39 @@
+{ lib, ... }:
+{
+  name = "oxwm";
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      sigmanificient
+      tonybanters
+    ];
+  };
+
+  nodes.machine =
+    { pkgs, lib, ... }:
+    {
+      imports = [
+        ./common/x11.nix
+        ./common/user-account.nix
+      ];
+      test-support.displayManager.auto.user = "alice";
+      services.displayManager.defaultSession = lib.mkForce "oxwm";
+      services.xserver.windowManager.oxwm.enable = true;
+
+      environment.systemPackages = [ pkgs.alacritty ];
+    };
+
+  testScript = ''
+    with subtest("ensure x starts"):
+        machine.wait_for_x()
+        machine.wait_for_file("/home/alice/.Xauthority")
+        machine.succeed("xauth merge ~alice/.Xauthority")
+
+    with subtest("ensure we can open a new terminal"):
+        machine.sleep(2)
+        machine.send_key("meta_l-ret")
+        machine.wait_for_window(r"alice.*?machine")
+        machine.sleep(2)
+        machine.screenshot("terminal")
+  '';
+}
