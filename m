From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] shadps4: fix test
Date: Mon, 01 Dec 2025 13:42:59 +0000
Message-ID: <466816.patch.57780565c32c@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/57780565c32c47ed4bc6629ad60b5af68522924c
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8224f08f7c21b6c4df8f85c19ab58828c89adeb0)
---
 nixos/tests/shadps4.nix | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/shadps4.nix b/nixos/tests/shadps4.nix
index b6ac6397a642..76c282394dae 100644
--- a/nixos/tests/shadps4.nix
+++ b/nixos/tests/shadps4.nix
@@ -6,7 +6,7 @@
   };
 
   nodes.machine =
-    { config, pkgs, ... }:
+    { pkgs, ... }:
     {
       imports = [ ./common/x11.nix ];
 
@@ -80,37 +80,17 @@
 
     machine.wait_for_x()
 
-    with subtest("starting shadps4 works"):
-        machine.succeed("shadps4 >&2 &")
-        machine.wait_for_text("Directory to install games")
-        machine.screenshot("0001-shadps4-dir-setup-prompt")
-
-        machine.send_chars("/root\n")
-        machine.wait_for_text("Game List")
-        # Make it fullscreen, so mouse coords are simpler & content isn't cut off
-        machine.send_key("alt-f10")
-        # Should now see the rest too
-        machine.wait_for_text("Play Time")
-        machine.screenshot("0002-shadps4-started")
-
     with subtest("running example works"):
         # Ensure that chosen openorbis logo colour isn't present already
         assert (
             check_for_color(openorbisColor)(True) == False
         ), "openorbisColor {} was present on the screen before we launched anything!".format(openorbisColor)
 
-        machine.succeed("xdotool mousemove 20 30 click 1") # click on "File"
-        machine.wait_for_text("Boot Game")
-        machine.send_key("down")
-        machine.send_key("ret")
-
-        # Pick the PNG sample (hello world runs too, but text-only output is currently broken)
-        machine.wait_for_text("Look in")
-        machine.send_chars("/etc/openorbis-sample-packages/OpenOrbis-PNG-Sample/uroot/eboot.bin\n")
+        machine.succeed("shadps4 /etc/openorbis-sample-packages/OpenOrbis-PNG-Sample/uroot/eboot.bin >&2 &")
 
         # Look for logo
         with machine.nested("Waiting for the screen to have openorbisColor {} on it:".format(openorbisColor)):
             retry(check_for_color(openorbisColor))
-        machine.screenshot("0003-shadps4-sample-running")
+        machine.screenshot("0001-shadps4-sample-running")
   '';
 }
