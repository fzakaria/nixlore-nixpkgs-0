From: "Alexander Foremny" <aforemny@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/xpra: add module test
Date: Fri, 27 Nov 2026 23:27:34 +0000
Message-ID: <594383.patch.1a4dfe8d27ba@nixpkgs.nixlore.dev>
In-Reply-To: <594383@nixpkgs.nixlore.dev>
References: <594383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594383/commits/1a4dfe8d27bab6ea16d5056eb9e38c15909d7947
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/xpra.nix      | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 nixos/tests/xpra.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 665615ca3806..e573126ef462 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2068,6 +2068,7 @@ in
   xmonad = runTest ./xmonad.nix;
   xmonad-xdg-autostart = runTest ./xmonad-xdg-autostart.nix;
   xpadneo = runTest ./xpadneo.nix;
+  xpra = runTest ./xpra.nix;
   xray = import ./xray.nix { inherit runTest; };
   xrdp = runTest ./xrdp.nix;
   xrdp-with-audio-pulseaudio = runTest ./xrdp-with-audio-pulseaudio.nix;
diff --git a/nixos/tests/xpra.nix b/nixos/tests/xpra.nix
new file mode 100644
index 000000000000..44ab9e4ec385
--- /dev/null
+++ b/nixos/tests/xpra.nix
@@ -0,0 +1,18 @@
+{ lib, ... }:
+{
+  name = "xpra";
+  meta.maintainers = with lib.maintainers; [ aforemny ];
+
+  nodes.machine = {
+    services.xserver.enable = true;
+    services.xserver.displayManager.xpra.enable = true;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("display-manager.service")
+    # The unit is active as soon as xpra starts; the TCP listener comes up
+    # just before "xpra is ready".
+    machine.wait_for_open_port(10000)
+    machine.succeed("xpra version --socket-dirs=/run/xpra :0")
+  '';
+}
