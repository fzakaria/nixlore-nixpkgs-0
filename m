From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests: add gtk-icon-cache
Date: Fri, 21 Aug 2026 12:48:42 +0000
Message-ID: <555052.patch.8f3453f07ed2@nixpkgs.nixlore.dev>
In-Reply-To: <555052@nixpkgs.nixlore.dev>
References: <555052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555052/commits/8f3453f07ed25fc83593109e51c23dd00422169b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks that a graphical session without services.xserver.enable gets icon
theme caches, and that a headless system does not.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 nixos/tests/all-tests.nix      |  1 +
 nixos/tests/gtk-icon-cache.nix | 37 ++++++++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 nixos/tests/gtk-icon-cache.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3576dc1124c..386336ca84ea 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -742,6 +742,7 @@ in
     mirrored-boots = runTest ./grub/mirrored-boots.nix;
   };
   gs1200-exporter = runTest ./gs1200-exporter.nix;
+  gtk-icon-cache = runTest ./gtk-icon-cache.nix;
   guacamole-server = runTest ./guacamole-server.nix;
   guix = handleTest ./guix { };
   gvisor = runTest ./gvisor.nix;
diff --git a/nixos/tests/gtk-icon-cache.nix b/nixos/tests/gtk-icon-cache.nix
new file mode 100644
index 000000000000..012e7a40b3a5
--- /dev/null
+++ b/nixos/tests/gtk-icon-cache.nix
@@ -0,0 +1,37 @@
+{ lib, ... }:
+{
+  name = "gtk-icon-cache";
+  meta.maintainers = [ ];
+
+  nodes = {
+    # A Wayland session sets services.graphical-desktop.enable without
+    # services.xserver.enable, the way programs/wayland/wayland-session.nix does
+    # for sway, hyprland, niri and friends.
+    wayland =
+      { ... }:
+      {
+        services.graphical-desktop.enable = true;
+      };
+
+    headless =
+      { ... }:
+      {
+        services.graphical-desktop.enable = false;
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    wayland.wait_for_unit("multi-user.target")
+    headless.wait_for_unit("multi-user.target")
+
+    cache = "/run/current-system/sw/share/icons/hicolor/icon-theme.cache"
+
+    # A graphical session gets icon theme caches even without X11.
+    wayland.succeed(f"test -f {cache}")
+
+    # A headless system does not build them.
+    headless.fail(f"test -e {cache}")
+  '';
+}
