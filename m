From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/logkeys: fix failure
Date: Mon, 07 Sep 2026 21:36:33 +0000
Message-ID: <561043.patch.3700e6b8892c@nixpkgs.nixlore.dev>
In-Reply-To: <561043@nixpkgs.nixlore.dev>
References: <561043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561043/commits/3700e6b8892ca7dc95fbd06ed504a2b7ba8e8ec1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PCI slot was hardcoded and did no longer match the correct address.
This fix makes the test more robust against future changes to the
address by globbing the device instead of hardcoding it.
---
 nixos/tests/logkeys.nix | 30 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/logkeys.nix b/nixos/tests/logkeys.nix
index eeb4c27ee2b0..8885b4e571d9 100644
--- a/nixos/tests/logkeys.nix
+++ b/nixos/tests/logkeys.nix
@@ -3,26 +3,24 @@
   name = "logkeys";
   meta.maintainers = with lib.maintainers; [ h7x4 ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      imports = [ ./common/user-account.nix ];
+  nodes.machine = {
+    imports = [ ./common/user-account.nix ];
 
-      services.getty.autologinUser = "alice";
+    services.getty.autologinUser = "alice";
 
-      services.logkeys = {
-        enable = true;
-        device = "virtio-kbd";
-      };
-
-      # logkeys doesn't support specifying a device in `by-path`.
-      # In order not to make the test dependend on the ordering of the input event devices,
-      # we'll create a custom symlink before starting the service.
-      systemd.services.logkeys.serviceConfig.ExecStartPre = [
-        "+${lib.getExe' pkgs.coreutils "ln"} -s /dev/input/by-path/pci-0000:00:0a.0-event-kbd /dev/input/virtio-kbd"
-      ];
+    services.logkeys = {
+      enable = true;
+      device = "virtio-kbd";
     };
 
+    # logkeys doesn't support specifying a device in `by-path`.
+    # In order not to make the test dependend on the ordering of the input event devices,
+    # we'll create a custom symlink before starting the service.
+    systemd.services.logkeys.preStart = ''
+      ln -sf /dev/input/by-path/pci-*-event-kbd /dev/input/virtio-kbd
+    '';
+  };
+
   testScript = ''
     machine.wait_for_unit("getty@tty1.service")
     machine.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
