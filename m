From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/lemurs: check input in X sessions
Date: Tue, 29 Sep 2026 21:06:39 +0000
Message-ID: <568385.patch.6cc8676cb041@nixpkgs.nixlore.dev>
In-Reply-To: <568385@nixpkgs.nixlore.dev>
References: <568385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568385/commits/6cc8676cb0417ec12441d8c1a540b7253d0c196d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xorg tests only checked that icewm is running, which also passed
while X had no input devices. Check that X has a keyboard and pointer,
and that key presses reach the session by starting xterm via the icewm
menu.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/lemurs/lemurs-xorg-script.nix | 20 ++++++++++++++++++++
 nixos/tests/lemurs/lemurs-xorg.nix        | 22 +++++++++++++++++++++-
 2 files changed, 41 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/lemurs/lemurs-xorg-script.nix b/nixos/tests/lemurs/lemurs-xorg-script.nix
index b64952a564be..6d619469ba47 100644
--- a/nixos/tests/lemurs/lemurs-xorg-script.nix
+++ b/nixos/tests/lemurs/lemurs-xorg-script.nix
@@ -17,6 +17,8 @@
 
       services.xserver.enable = true;
 
+      environment.systemPackages = [ pkgs.xinput ];
+
       environment.etc."lemurs/wms/icewm" = {
         mode = "755";
         text = ''
@@ -42,5 +44,23 @@
       machine.sleep(10)
       machine.succeed("pgrep -u alice icewm")
       machine.screenshot("postlogin")
+
+    with subtest("X server has keyboard and pointer"):
+      display = machine.succeed(
+        "tr '\\0' '\\n' < /proc/$(pgrep -u alice -x icewm)/environ | sed -n 's/^DISPLAY=//p'"
+      ).strip()
+      xinput = f"su alice -c 'DISPLAY={display} XAUTHORITY=/home/alice/.Xauthority xinput list --short'"
+      devices = machine.succeed(xinput)
+      print(devices)
+      machine.succeed(f"{xinput} | grep -v -e 'Virtual core' -e XTEST | grep 'slave  keyboard'")
+      machine.succeed(f"{xinput} | grep -v -e 'Virtual core' -e XTEST | grep 'slave  pointer'")
+
+    with subtest("Keyboard input reaches the session"):
+      # Open the icewm menu and start its first entry (xterm)
+      machine.send_key("ctrl-esc")
+      machine.sleep(2)
+      machine.send_key("ret")
+      machine.wait_until_succeeds("pgrep -u alice xterm")
+      machine.screenshot("xterm")
   '';
 }
diff --git a/nixos/tests/lemurs/lemurs-xorg.nix b/nixos/tests/lemurs/lemurs-xorg.nix
index 8fa1ffe3f0c9..af0d322328f3 100644
--- a/nixos/tests/lemurs/lemurs-xorg.nix
+++ b/nixos/tests/lemurs/lemurs-xorg.nix
@@ -9,7 +9,7 @@
   };
 
   nodes.machine =
-    { ... }:
+    { pkgs, ... }:
     {
       imports = [ ../common/user-account.nix ];
 
@@ -18,6 +18,8 @@
       services.xserver.enable = true;
 
       services.xserver.windowManager.icewm.enable = true;
+
+      environment.systemPackages = [ pkgs.xinput ];
     };
 
   testScript = ''
@@ -36,5 +38,23 @@
       machine.sleep(10)
       machine.succeed("pgrep -u alice icewm")
       machine.screenshot("postlogin")
+
+    with subtest("X server has keyboard and pointer"):
+      display = machine.succeed(
+        "tr '\\0' '\\n' < /proc/$(pgrep -u alice -x icewm)/environ | sed -n 's/^DISPLAY=//p'"
+      ).strip()
+      xinput = f"su alice -c 'DISPLAY={display} XAUTHORITY=/home/alice/.Xauthority xinput list --short'"
+      devices = machine.succeed(xinput)
+      print(devices)
+      machine.succeed(f"{xinput} | grep -v -e 'Virtual core' -e XTEST | grep 'slave  keyboard'")
+      machine.succeed(f"{xinput} | grep -v -e 'Virtual core' -e XTEST | grep 'slave  pointer'")
+
+    with subtest("Keyboard input reaches the session"):
+      # Open the icewm menu and start its first entry (xterm)
+      machine.send_key("ctrl-esc")
+      machine.sleep(2)
+      machine.send_key("ret")
+      machine.wait_until_succeeds("pgrep -u alice xterm")
+      machine.screenshot("xterm")
   '';
 }
