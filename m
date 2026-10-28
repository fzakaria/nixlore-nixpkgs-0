From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/repath-studio: undo timedelta changes
Date: Wed, 28 Oct 2026 10:08:39 +0000
Message-ID: <579994.patch.57a1ba25caac@nixpkgs.nixlore.dev>
In-Reply-To: <579994@nixpkgs.nixlore.dev>
References: <579994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579994/commits/57a1ba25caac3dae711363c2167fc3b94c0858a3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: on stable https://github.com/NixOS/nixpkgs/pull/542374 wasn't backported
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/repath-studio.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/repath-studio.nix b/nixos/tests/repath-studio.nix
index 3501b9d31243..4406031e682e 100644
--- a/nixos/tests/repath-studio.nix
+++ b/nixos/tests/repath-studio.nix
@@ -44,8 +44,6 @@
   interactive.sshBackdoor.enable = true;
 
   testScript = /* py */ ''
-    from datetime import timedelta
-
     start_all()
 
     machine.wait_for_x()
@@ -56,9 +54,9 @@
     machine.send_key("kp_enter") # OK
 
     # Wait for the home screen and create a new document
-    machine.sleep(duration=timedelta(seconds=2))
+    machine.sleep(2)
     machine.execute("su - alice -c \"DISPLAY=:0 xdotool key ctrl+n\"")
-    machine.sleep(duration=timedelta(seconds=2))
+    machine.sleep(2)
 
     # move the mouse to the "Save" icon on the toolbar
     machine.execute("su - alice -c \"DISPLAY=:0 xdotool mousemove --sync 95 65\"")
@@ -69,13 +67,13 @@
         if status == 0:
             break
         machine.execute("su - alice -c \"DISPLAY=:0 xdotool click 1\"")
-        machine.sleep(duration=timedelta(seconds=1))
+        machine.sleep(1)
 
     # wait for the GTK dialog to focus the text input field
-    machine.sleep(duration=timedelta(seconds=3))
+    machine.sleep(3)
     machine.send_chars("saved.rps") # avoid using absolute path here, doesn't work for some reason
     # wait for text to be typed
-    machine.sleep(duration=timedelta(seconds=2))
+    machine.sleep(2)
 
     machine.execute("su - alice -c \"DISPLAY=:0 xdotool key alt+s\"") # save file
     machine.wait_until_succeeds("ls /home/alice/saved.rps")
