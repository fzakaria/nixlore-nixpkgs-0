From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.zoom-us: fail fast when Zoom does not start
Date: Thu, 01 Oct 2026 04:43:50 +0000
Message-ID: <568883.patch.bdd15b5e11c9@nixpkgs.nixlore.dev>
In-Reply-To: <568883@nixpkgs.nixlore.dev>
References: <568883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568883/commits/bdd15b5e11c978afbca5ba89a77884851eb1e772
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait for the main window with a bounded timeout, and stop as soon as the launcher
process exits. A startup failure such as a missing shared library is now reported
right away instead of after the 15 minute window timeout. Match the window title
as a substring, as wait_for_window did, so titles such as
"Zoom Workplace - <account>" still count.

Assisted-by: OpenCode / DeepSeek V4.1 Flash
---
 nixos/tests/zoom-us.nix | 33 ++++++++++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/zoom-us.nix b/nixos/tests/zoom-us.nix
index a8a6a3f2f9ea..aa5a082d403d 100644
--- a/nixos/tests/zoom-us.nix
+++ b/nixos/tests/zoom-us.nix
@@ -10,11 +10,38 @@
     };
 
   testScript = ''
+    import time
+
     machine.succeed("which zoom")  # fail early if this is missing
     machine.wait_for_x()
-    machine.execute("zoom >&2 &")
-    machine.wait_for_window("Zoom Workplace")
+    machine.execute("zoom > /tmp/zoom-us.log 2>&1 & echo $! > /tmp/zoom-us.pid")
+
+    def has_zoom_window():
+        return any("Zoom Workplace" in name for name in machine.get_window_names())
+
+    # Zoom should open its main window shortly after startup. Poll for it, but
+    # stop as soon as the launcher process exits (for example because of a
+    # missing shared library) instead of waiting for the whole window timeout.
+    deadline = time.time() + 120
+    while not has_zoom_window():
+        if machine.execute("kill -0 $(cat /tmp/zoom-us.pid)")[0] != 0:
+            raise Exception(
+                "zoom exited before opening its main window:\n"
+                + machine.execute("cat /tmp/zoom-us.log")[1]
+            )
+        if time.time() > deadline:
+            raise Exception(
+                "timed out waiting for the Zoom Workplace window:\n"
+                + machine.execute("cat /tmp/zoom-us.log")[1]
+            )
+        time.sleep(1)
+
+    # The window should stay open for a while instead of crashing on startup.
     machine.sleep(20)
-    machine.wait_for_window("Zoom Workplace")
+    if not has_zoom_window():
+        raise Exception(
+            "the Zoom Workplace window disappeared shortly after startup:\n"
+            + machine.execute("cat /tmp/zoom-us.log")[1]
+        )
   '';
 }
