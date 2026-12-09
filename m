From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixosTests.zoom-us: split into a directory of tests
Date: Wed, 09 Dec 2026 16:47:23 +0000
Message-ID: <599919.patch.1c917af3daf7@nixpkgs.nixlore.dev>
In-Reply-To: <599919@nixpkgs.nixlore.dev>
References: <599919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599919/commits/1c917af3daf78bcaa48b5f1757a392efdd859a1a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  2 +-
 nixos/tests/zoom-us.nix             | 47 -----------------------------
 nixos/tests/zoom-us/common.nix      |  8 +++++
 nixos/tests/zoom-us/default.nix     |  4 +++
 nixos/tests/zoom-us/helpers.py      | 34 +++++++++++++++++++++
 nixos/tests/zoom-us/x11.nix         | 21 +++++++++++++
 pkgs/by-name/zo/zoom-us/package.nix |  2 +-
 7 files changed, 69 insertions(+), 49 deletions(-)
 delete mode 100644 nixos/tests/zoom-us.nix
 create mode 100644 nixos/tests/zoom-us/common.nix
 create mode 100644 nixos/tests/zoom-us/default.nix
 create mode 100644 nixos/tests/zoom-us/helpers.py
 create mode 100644 nixos/tests/zoom-us/x11.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..60c406f0d5ff 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2107,7 +2107,7 @@ in
   zipline = runTest ./zipline.nix;
   zoneminder = runTest ./zoneminder.nix;
   zookeeper = runTest ./zookeeper.nix;
-  zoom-us = runTest ./zoom-us.nix;
+  zoom-us = import ./zoom-us { inherit runTest; };
   zram-generator = runTest ./zram-generator.nix;
   zrepl = runTest ./zrepl.nix;
   zwave-js = runTest ./zwave-js.nix;
diff --git a/nixos/tests/zoom-us.nix b/nixos/tests/zoom-us.nix
deleted file mode 100644
index 5113453845eb..000000000000
--- a/nixos/tests/zoom-us.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "zoom-us";
-  meta = { inherit (pkgs.zoom-us.meta) maintainers; };
-
-  nodes.machine = {
-    imports = [ ./common/x11.nix ];
-    programs.zoom-us.enable = true;
-  };
-
-  testScript = ''
-    import time
-    from datetime import timedelta
-
-    machine.succeed("which zoom")  # fail early if this is missing
-    machine.wait_for_x()
-    machine.execute("zoom > /tmp/zoom-us.log 2>&1 & echo $! > /tmp/zoom-us.pid")
-
-    def has_zoom_window():
-        return any("Zoom Workplace" in name for name in machine.get_window_names())
-
-    # Zoom should open its main window shortly after startup. Poll for it, but
-    # stop as soon as the launcher process exits (for example because of a
-    # missing shared library) instead of waiting for the whole window timeout.
-    deadline = time.time() + 120
-    while not has_zoom_window():
-        if machine.execute("kill -0 $(cat /tmp/zoom-us.pid)")[0] != 0:
-            raise Exception(
-                "zoom exited before opening its main window:\n"
-                + machine.execute("cat /tmp/zoom-us.log")[1]
-            )
-        if time.time() > deadline:
-            raise Exception(
-                "timed out waiting for the Zoom Workplace window:\n"
-                + machine.execute("cat /tmp/zoom-us.log")[1]
-            )
-        time.sleep(1)
-
-    # The window should stay open for a while instead of crashing on startup.
-    machine.sleep(duration=timedelta(seconds=20))
-    if not has_zoom_window():
-        raise Exception(
-            "the Zoom Workplace window disappeared shortly after startup:\n"
-            + machine.execute("cat /tmp/zoom-us.log")[1]
-        )
-  '';
-}
diff --git a/nixos/tests/zoom-us/common.nix b/nixos/tests/zoom-us/common.nix
new file mode 100644
index 000000000000..4d2db7fff628
--- /dev/null
+++ b/nixos/tests/zoom-us/common.nix
@@ -0,0 +1,8 @@
+{ lib, pkgs, ... }:
+{
+  meta = { inherit (pkgs.zoom-us.meta) maintainers; };
+
+  nodes.machine.programs.zoom-us.enable = true;
+
+  testScript = lib.mkBefore (lib.readFile ./helpers.py);
+}
diff --git a/nixos/tests/zoom-us/default.nix b/nixos/tests/zoom-us/default.nix
new file mode 100644
index 000000000000..c976e3aa8623
--- /dev/null
+++ b/nixos/tests/zoom-us/default.nix
@@ -0,0 +1,4 @@
+{ runTest, ... }:
+{
+  x11 = runTest ./x11.nix;
+}
diff --git a/nixos/tests/zoom-us/helpers.py b/nixos/tests/zoom-us/helpers.py
new file mode 100644
index 000000000000..22512e542262
--- /dev/null
+++ b/nixos/tests/zoom-us/helpers.py
@@ -0,0 +1,34 @@
+import time
+from datetime import timedelta
+
+ZOOM_LOG = "/tmp/zoom-us.log"
+ZOOM_PID = "/tmp/zoom-us.pid"
+ZOOM_WINDOW = "Zoom Workplace"
+ZOOM_COMMAND = f"zoom > {ZOOM_LOG} 2>&1 & echo $! > {ZOOM_PID}"
+
+
+def zoom_failure(message):
+    return Exception(f"{message}:\n" + machine.execute(f"cat {ZOOM_LOG}")[1])
+
+
+def zoom_running():
+    return machine.execute(f"kill -0 $(cat {ZOOM_PID})")[0] == 0
+
+
+def wait_for_zoom_window(find_window, timeout=120):
+    deadline = time.monotonic() + timeout
+    while (window := find_window()) is None:
+        # Fail fast, e.g. on a missing library, instead of waiting out the timeout.
+        if not zoom_running():
+            raise zoom_failure("zoom exited before opening its main window")
+        if time.monotonic() > deadline:
+            raise zoom_failure(f"timed out waiting for the {ZOOM_WINDOW} window")
+        time.sleep(1)
+    return window
+
+
+def check_zoom_stays_up(find_window):
+    # Catch crashes shortly after startup.
+    machine.sleep(duration=timedelta(seconds=20))
+    if find_window() is None:
+        raise zoom_failure(f"the {ZOOM_WINDOW} window disappeared shortly after startup")
diff --git a/nixos/tests/zoom-us/x11.nix b/nixos/tests/zoom-us/x11.nix
new file mode 100644
index 000000000000..a4358114383d
--- /dev/null
+++ b/nixos/tests/zoom-us/x11.nix
@@ -0,0 +1,21 @@
+{
+  name = "zoom-us-x11";
+
+  imports = [ ./common.nix ];
+
+  nodes.machine = {
+    imports = [ ../common/x11.nix ];
+  };
+
+  testScript = ''
+    def find_zoom_window():
+        return next((n for n in machine.get_window_names() if ZOOM_WINDOW in n), None)
+
+    machine.succeed("which zoom")  # fail early if this is missing
+    machine.wait_for_x()
+    machine.execute(ZOOM_COMMAND)
+
+    wait_for_zoom_window(find_zoom_window)
+    check_zoom_stays_up(find_zoom_window)
+  '';
+}
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 624872e803ca..0fe22dba5061 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -130,7 +130,7 @@ let
     dontPatchELF = true;
 
     passthru.updateScript = ./update.sh;
-    passthru.tests.nixos-module = nixosTests.zoom-us;
+    passthru.tests = nixosTests.zoom-us;
 
     meta = {
       homepage = "https://zoom.us/";
