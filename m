From: "ncguilbeault" <ncguilbeault@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/localed-keyboard: init
Date: Tue, 14 Jul 2026 11:06:26 +0000
Message-ID: <541764.patch.49197296f5b0@nixpkgs.nixlore.dev>
In-Reply-To: <541764@nixpkgs.nixlore.dev>
References: <541764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541764/commits/49197296f5b0dfe80589adb934917828a64fee67
X-GitHub-Login: ncguilbeault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks that systemd-localed reports the configured X11 keyboard layout from the generated 00-keyboard.conf, both with the xkb variant unset (the default) and with it set. Compositors such as kwin read the keymap from org.freedesktop.locale1, so localed failing to parse the file silently falls back to the us layout in the SDDM greeter; this path had no test coverage, which is how the systemd 261 regression (systemd/systemd#43007) went unnoticed by the existing keymap tests.
---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/localed-keyboard.nix | 40 ++++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 nixos/tests/localed-keyboard.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 029a2543ec93..19d378da77ed 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -957,6 +957,7 @@ in
   lldap = runTest ./lldap.nix;
   local-content-share = runTest ./local-content-share.nix;
   locale = runTest ./locale.nix;
+  localed-keyboard = runTest ./localed-keyboard.nix;
   localsend = runTest ./localsend.nix;
   locate = runTest ./locate.nix;
   login = runTest ./login.nix;
diff --git a/nixos/tests/localed-keyboard.nix b/nixos/tests/localed-keyboard.nix
new file mode 100644
index 000000000000..a78bd9f5e155
--- /dev/null
+++ b/nixos/tests/localed-keyboard.nix
@@ -0,0 +1,40 @@
+# Checks that systemd-localed reports the X11 keyboard configuration from the
+# generated /etc/X11/xorg.conf.d/00-keyboard.conf. Compositors such as kwin
+# (kwin_wayland --locale1, used by the SDDM greeter) read the keymap from the
+# org.freedesktop.locale1 D-Bus interface, so localed failing to parse the file
+# leaves them on the default us layout.
+# Regression test for https://github.com/systemd/systemd/issues/43007.
+{ ... }:
+{
+  name = "localed-keyboard";
+  meta.maintainers = [ ];
+
+  nodes = {
+    # xkb.variant deliberately left at its default "": empty values must not
+    # end up in 00-keyboard.conf, where systemd-localed (since v261) treats
+    # them as invalid and then discards the whole file.
+    default_variant = {
+      services.graphical-desktop.enable = true;
+      services.xserver.xkb.layout = "gb";
+    };
+
+    with_variant = {
+      services.graphical-desktop.enable = true;
+      services.xserver.xkb.layout = "gb";
+      services.xserver.xkb.variant = "extd";
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    default_variant.wait_for_unit("multi-user.target")
+    out = default_variant.succeed("localectl status")
+    assert "X11 Layout: gb" in out, out
+
+    with_variant.wait_for_unit("multi-user.target")
+    out = with_variant.succeed("localectl status")
+    assert "X11 Layout: gb" in out, out
+    assert "X11 Variant: extd" in out, out
+  '';
+}
