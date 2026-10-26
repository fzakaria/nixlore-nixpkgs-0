From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.lomiri-gallery-app: Fix warnings on sleep calls
Date: Mon, 26 Oct 2026 19:25:32 +0000
Message-ID: <579357.patch.e953af2dad90@nixpkgs.nixlore.dev>
In-Reply-To: <579357@nixpkgs.nixlore.dev>
References: <579357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579357/commits/e953af2dad90ece7e37ad5c24109a1941cc1d022
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-gallery-app.nix | 34 +++++++++++++++++-------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/lomiri-gallery-app.nix b/nixos/tests/lomiri-gallery-app.nix
index 244c37be49c4..32ac5170972d 100644
--- a/nixos/tests/lomiri-gallery-app.nix
+++ b/nixos/tests/lomiri-gallery-app.nix
@@ -107,6 +107,8 @@ let
         enableOCR = true;
 
         testScript = ''
+          import datetime
+
           machine.wait_for_x()
 
           machine.succeed("mkdir /root/${dirOf file}")
@@ -143,21 +145,21 @@ let
           with subtest("lomiri gallery finds files"):
               machine.succeed("lomiri-gallery-app >&2 &")
               machine.wait_for_console_text("media files loaded")
-              machine.sleep(10)
+              machine.sleep(datetime.timedelta(seconds=10))
               machine.send_key("alt-f10")
-              machine.sleep(5)
+              machine.sleep(datetime.timedelta(seconds=5))
               machine.wait_for_text(r"(Albums|Events|Photos|${imageLabel})")
 
               machine.succeed("xdotool mousemove 30 40 click 1") # burger menu for categories
-              machine.sleep(2)
+              machine.sleep(datetime.timedelta(seconds=2))
               machine.succeed("xdotool mousemove 30 ${burgerMenuYCoord} click 1") # category for file
-              machine.sleep(2)
+              machine.sleep(datetime.timedelta(seconds=2))
               machine.screenshot("lomiri-gallery_photos")
 
           machine.succeed("xdotool mousemove 80 140 click 1") # select first one
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
           machine.succeed("xdotool mousemove 80 140 click 1") # enable top-bar
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
 
         ''
         + (
@@ -169,10 +171,10 @@ let
                   machine.succeed("xdotool mousemove ${
                     if buttonIsOffset then "900" else "940"
                   } 50 click 1") # open media information
-                  machine.sleep(2)
+                  machine.sleep(datetime.timedelta(seconds=2))
                   machine.screenshot("lomiri-gallery_${format}_info")
                   machine.send_key("esc")
-                  machine.sleep(2)
+                  machine.sleep(datetime.timedelta(seconds=2))
                   machine.wait_for_text("${imageLabel}") # make sure media shows fine
             ''
         );
@@ -244,14 +246,16 @@ in
       enableOCR = true;
 
       testScript = ''
+        import datetime
+
         machine.wait_for_x()
 
         with subtest("lomiri gallery launches"):
             machine.succeed("lomiri-gallery-app >&2 &")
             machine.wait_for_console_text("media files loaded")
-            machine.sleep(10)
+            machine.sleep(datetime.timedelta(seconds=10))
             machine.send_key("alt-f10")
-            machine.sleep(5)
+            machine.sleep(datetime.timedelta(seconds=5))
             machine.wait_for_text(r"(Albums|Events|Photos)")
             machine.screenshot("lomiri-gallery_open")
 
@@ -263,9 +267,9 @@ in
         with subtest("lomiri gallery localisation works"):
             machine.succeed("env LANG=de_DE.UTF-8 lomiri-gallery-app >&2 &")
             machine.wait_for_console_text("media files loaded")
-            machine.sleep(10)
+            machine.sleep(datetime.timedelta(seconds=10))
             machine.send_key("alt-f10")
-            machine.sleep(5)
+            machine.sleep(datetime.timedelta(seconds=5))
             machine.wait_for_text(r"(Alben|Ereignisse|Fotos)")
             machine.screenshot("lomiri-gallery_localised")
       '';
@@ -280,17 +284,17 @@ in
     customTest = ''
       with subtest("lomiri gallery handles mp4"):
           machine.succeed("xdotool mousemove 935 40 click 1") # open media information
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
           machine.screenshot("lomiri-gallery_mp4_info")
           machine.send_key("esc")
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
 
           machine.wait_for_text("${imageLabel}") # make sure thumbnail processing worked
           machine.screenshot("lomiri-gallery_mp4_thumbnail")
 
           machine.succeed("xdotool mousemove 510 380 click 1") # dispatch to system's video handler
           machine.wait_until_succeeds("pgrep -u root -f mpv") # wait for video to start
-          machine.sleep(10)
+          machine.sleep(datetime.timedelta(seconds=10))
           machine.succeed("pgrep -u root -f mpv") # should still be playing
           machine.screenshot("lomiri-gallery_mp4_dispatch")
     '';
