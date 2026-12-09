From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] nixosTests.zoom-us: test Wayland under Sway
Date: Wed, 09 Dec 2026 16:47:24 +0000
Message-ID: <599919.patch.f9204b903a32@nixpkgs.nixlore.dev>
In-Reply-To: <599919@nixpkgs.nixlore.dev>
References: <599919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599919/commits/f9204b903a32eafef1af0bcff6f053917784124b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zoom-us/default.nix |  1 +
 nixos/tests/zoom-us/helpers.py  |  6 +++
 nixos/tests/zoom-us/sway.nix    | 76 +++++++++++++++++++++++++++++++++
 3 files changed, 83 insertions(+)
 create mode 100644 nixos/tests/zoom-us/sway.nix

diff --git a/nixos/tests/zoom-us/default.nix b/nixos/tests/zoom-us/default.nix
index c976e3aa8623..2ca35df419ae 100644
--- a/nixos/tests/zoom-us/default.nix
+++ b/nixos/tests/zoom-us/default.nix
@@ -1,4 +1,5 @@
 { runTest, ... }:
 {
+  sway = runTest ./sway.nix;
   x11 = runTest ./x11.nix;
 }
diff --git a/nixos/tests/zoom-us/helpers.py b/nixos/tests/zoom-us/helpers.py
index 22512e542262..a9451a83f9ce 100644
--- a/nixos/tests/zoom-us/helpers.py
+++ b/nixos/tests/zoom-us/helpers.py
@@ -32,3 +32,9 @@ def check_zoom_stays_up(find_window):
     machine.sleep(duration=timedelta(seconds=20))
     if find_window() is None:
         raise zoom_failure(f"the {ZOOM_WINDOW} window disappeared shortly after startup")
+
+
+def stop_zoom():
+    # Anchored so that it doesn't match this shell.
+    machine.succeed("pkill -f '^/opt/zoom/' || true")
+    machine.wait_until_fails(f"kill -0 $(cat {ZOOM_PID})")
diff --git a/nixos/tests/zoom-us/sway.nix b/nixos/tests/zoom-us/sway.nix
new file mode 100644
index 000000000000..92cd1ca13126
--- /dev/null
+++ b/nixos/tests/zoom-us/sway.nix
@@ -0,0 +1,76 @@
+{
+  name = "zoom-us-sway";
+
+  imports = [ ./common.nix ];
+
+  nodes.machine = {
+    imports = [ ../common/user-account.nix ];
+
+    services.getty.autologinUser = "alice";
+    # Zoom checks XDG_SESSION_TYPE, which a display manager would set.
+    programs.bash.loginShellInit = ''
+      if [ "$(tty)" = "/dev/tty1" ]; then
+        export XDG_SESSION_TYPE=wayland
+        exec sway
+      fi
+    '';
+
+    programs.sway.enable = true;
+    environment.variables = {
+      SWAYSOCK = "/tmp/sway-ipc.sock";
+      # The GLES2 renderer doesn't work inside the VM.
+      WLR_RENDERER = "pixman";
+    };
+
+    # Sway doesn't start with the default `-vga std`.
+    virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
+    virtualisation.memorySize = 2048;
+  };
+
+  testScript = ''
+    import json
+    import shlex
+
+    ZOOM_CONF = "~alice/.config/zoomus.conf"
+
+
+    def swaymsg(*args):
+        command = shlex.join(["swaymsg", *args])
+        return machine.succeed(f"su - alice -c {shlex.quote(command)}")
+
+
+    def walk(node):
+        yield node
+        for child in node.get("nodes", []) + node.get("floating_nodes", []):
+            yield from walk(child)
+
+
+    def find_zoom_window():
+        tree = json.loads(swaymsg("-t", "get_tree"))
+        return next((n for n in walk(tree) if ZOOM_WINDOW in (n.get("name") or "")), None)
+
+
+    def run_zoom(expected_shell):
+        swaymsg("exec", ZOOM_COMMAND)
+        wait_for_zoom_window(find_zoom_window)
+        check_zoom_stays_up(find_zoom_window)
+        shell = find_zoom_window()["shell"]
+        stop_zoom()
+        if shell != expected_shell:
+            raise Exception(f"expected the {ZOOM_WINDOW} window to use {expected_shell}, not {shell}")
+
+
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_file("/run/user/1000/wayland-1")
+    machine.wait_for_file("/tmp/sway-ipc.sock")
+
+    with subtest("Zoom runs under XWayland by default"):
+        run_zoom("xwayland")
+        machine.succeed(f"grep -qx xwayland=true {ZOOM_CONF}")
+
+    with subtest("Zoom runs natively on Wayland with xwayland=false"):
+        # Zoom ignores QT_QPA_PLATFORM=wayland.
+        machine.succeed(f"sed -i 's/^xwayland=true$/xwayland=false/' {ZOOM_CONF}")
+        run_zoom("xdg_shell")
+  '';
+}
