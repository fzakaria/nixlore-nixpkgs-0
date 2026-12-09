From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nixosTests.zoom-us: check the FHS environment the module builds
Date: Wed, 09 Dec 2026 16:47:25 +0000
Message-ID: <599919.patch.c6c1811cf411@nixpkgs.nixlore.dev>
In-Reply-To: <599919@nixpkgs.nixlore.dev>
References: <599919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599919/commits/c6c1811cf41135e0a18b39a7e124c1ab78da2f31
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zoom-us/common.nix | 11 ++++++++++-
 nixos/tests/zoom-us/helpers.py |  8 ++++++++
 nixos/tests/zoom-us/sway.nix   |  8 ++++++++
 3 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/zoom-us/common.nix b/nixos/tests/zoom-us/common.nix
index 4d2db7fff628..87892cb9b770 100644
--- a/nixos/tests/zoom-us/common.nix
+++ b/nixos/tests/zoom-us/common.nix
@@ -4,5 +4,14 @@
 
   nodes.machine.programs.zoom-us.enable = true;
 
-  testScript = lib.mkBefore (lib.readFile ./helpers.py);
+  testScript = lib.mkBefore (
+    { nodes, ... }:
+    let
+      # Not pkgs.zoom-us, which lacks the module's overrides.
+      zoom = lib.findFirst (
+        p: lib.getName p == "zoom"
+      ) (throw "zoom is not in environment.systemPackages") nodes.machine.environment.systemPackages;
+    in
+    lib.replaceStrings [ "@zoomFhsenv@" ] [ "${zoom.fhsenv}" ] (lib.readFile ./helpers.py)
+  );
 }
diff --git a/nixos/tests/zoom-us/helpers.py b/nixos/tests/zoom-us/helpers.py
index a9451a83f9ce..3a831617feb9 100644
--- a/nixos/tests/zoom-us/helpers.py
+++ b/nixos/tests/zoom-us/helpers.py
@@ -5,6 +5,7 @@ ZOOM_LOG = "/tmp/zoom-us.log"
 ZOOM_PID = "/tmp/zoom-us.pid"
 ZOOM_WINDOW = "Zoom Workplace"
 ZOOM_COMMAND = f"zoom > {ZOOM_LOG} 2>&1 & echo $! > {ZOOM_PID}"
+ZOOM_FHSENV = "@zoomFhsenv@"
 
 
 def zoom_failure(message):
@@ -38,3 +39,10 @@ def stop_zoom():
     # Anchored so that it doesn't match this shell.
     machine.succeed("pkill -f '^/opt/zoom/' || true")
     machine.wait_until_fails(f"kill -0 $(cat {ZOOM_PID})")
+
+
+def check_fhsenv(present=(), absent=()):
+    for path in present:
+        machine.succeed(f"test -e {ZOOM_FHSENV}/{path}")
+    for path in absent:
+        machine.fail(f"test -e {ZOOM_FHSENV}/{path}")
diff --git a/nixos/tests/zoom-us/sway.nix b/nixos/tests/zoom-us/sway.nix
index 92cd1ca13126..e7b54d8651c2 100644
--- a/nixos/tests/zoom-us/sway.nix
+++ b/nixos/tests/zoom-us/sway.nix
@@ -60,6 +60,14 @@
             raise Exception(f"expected the {ZOOM_WINDOW} window to use {expected_shell}, not {shell}")
 
 
+    check_fhsenv(
+        present=[
+            "usr/lib64/libpulse.so.0",
+            "usr/share/xdg-desktop-portal/portals/gtk.portal",
+            "usr/share/xdg-desktop-portal/portals/wlr.portal",
+        ]
+    )
+
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_file("/run/user/1000/wayland-1")
     machine.wait_for_file("/tmp/sway-ipc.sock")
