From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] nixos/tests/cinnamon{,-wayland}: Adapt to Cinnamon 6.8
Date: Sun, 15 Nov 2026 05:49:27 +0000
Message-ID: <588480.patch.d8a52a45ebd8@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/d8a52a45ebd8d4bdbba4ae6aa6006798e96bada4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Restore screensaver subtest for wayland.
* Check for cinnamon-background-daemon.
* Replace gnome-terminal with velocitty.
* Fix leftover warnings related to datetime.timedelta.
* Add screenshot subtest.
---
 nixos/tests/cinnamon-wayland.nix | 27 ++++++++++++++++++++-------
 nixos/tests/cinnamon.nix         | 16 +++++++++++-----
 2 files changed, 31 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/cinnamon-wayland.nix b/nixos/tests/cinnamon-wayland.nix
index d6a9ad524d00..5385af50e841 100644
--- a/nixos/tests/cinnamon-wayland.nix
+++ b/nixos/tests/cinnamon-wayland.nix
@@ -16,6 +16,8 @@
         defaultSession = "cinnamon-wayland";
       };
 
+      virtualisation.memorySize = 2047;
+
       # For the sessionPath subtest.
       services.xserver.desktopManager.cinnamon.sessionPath = [ pkgs.gpaste ];
     };
@@ -53,7 +55,7 @@
 
       with subtest("Check if Cinnamon components actually start"):
           # https://unix.stackexchange.com/a/74186
-          for i in ["[c]sd-media-keys", "[x]app-sn-watcher", "[n]emo-desktop"]:
+          for i in ["[c]sd-media-keys", "[x]app-sn-watcher", "[n]emo-desktop", "[c]innamon-background-daemon"]:
             machine.wait_until_succeeds(f"pgrep -f \"{i}\"")
           machine.wait_until_succeeds("journalctl -b --grep 'Loaded applet menu@cinnamon.org'")
           machine.wait_until_succeeds("journalctl -b --grep 'calendar@cinnamon.org: Calendar events supported'")
@@ -75,16 +77,27 @@
           machine.sleep(datetime.timedelta(seconds=2))
           machine.screenshot("cinnamon_settings")
 
+      with subtest("Take a screenshot"):
+          machine.succeed("${su "gdbus call --session --dest org.cinnamon.Screenshot --object-path /org/cinnamon/Screenshot --method org.cinnamon.Screenshot.Screenshot false /tmp/cinnamon-screenshot.png false"} | grep -q true")
+          machine.succeed("test -s /tmp/cinnamon-screenshot.png")
+
       with subtest("Check if screensaver works"):
-          # This is not supported at the moment.
-          # https://trello.com/b/HHs01Pab/cinnamon-wayland
           machine.execute("${su "cinnamon-screensaver-command -l >&2 &"}")
-          machine.wait_until_succeeds("journalctl -b --grep 'cinnamon-screensaver is disabled in wayland sessions'")
+          machine.wait_until_succeeds("${su "cinnamon-screensaver-command -q"} | grep 'The screensaver is active'")
+          machine.sleep(datetime.timedelta(seconds=2))
+          machine.send_chars("${user.password}\n", delay=datetime.timedelta(seconds=0.2))
+          machine.wait_until_succeeds("${su "cinnamon-screensaver-command -q"} | grep 'The screensaver is inactive'")
+
+      with subtest("Open Velocitty"):
+          machine.succeed("${su "velocitty >&2 &"}")
+          machine.wait_until_succeeds("${eval "global.display.focus_window.wm_class"} | grep -i 'velocitty'")
+          machine.sleep(datetime.timedelta(seconds=2))
 
-      with subtest("Open GNOME Terminal"):
-          machine.succeed("${su "dbus-launch gnome-terminal"}")
-          machine.wait_until_succeeds("${eval "global.display.focus_window.wm_class"} | grep -i 'gnome-terminal'")
+      with subtest("Open virtual keyboard"):
+          machine.succeed("${su "dbus-send --print-reply --dest=org.Cinnamon /org/Cinnamon org.Cinnamon.ToggleKeyboard"}")
+          machine.wait_for_text('(Esc|123)')
           machine.sleep(datetime.timedelta(seconds=2))
+          machine.screenshot("cinnamon_virtual_keyboard")
 
       # Only can be tested after opening the above apps.
       with subtest("Check if x-d-p actually starts"):
diff --git a/nixos/tests/cinnamon.nix b/nixos/tests/cinnamon.nix
index 6d00578de1c7..722236c67ca2 100644
--- a/nixos/tests/cinnamon.nix
+++ b/nixos/tests/cinnamon.nix
@@ -18,6 +18,8 @@
       # For the sessionPath subtest.
       services.xserver.desktopManager.cinnamon.sessionPath = [ pkgs.gpaste ];
 
+      virtualisation.memorySize = 2047;
+
       # For OCR test.
       services.xserver.displayManager.lightdm.greeters.slick.extraConfig = ''
         enable-hidpi = on
@@ -68,7 +70,7 @@
 
       with subtest("Check if Cinnamon components actually start"):
           # https://unix.stackexchange.com/a/74186
-          for i in ["[c]sd-media-keys", "[c]innamon-killer-daemon", "[x]app-sn-watcher", "[n]emo-desktop"]:
+          for i in ["[c]sd-media-keys", "[c]innamon-killer-daemon", "[x]app-sn-watcher", "[n]emo-desktop", "[c]innamon-background-daemon"]:
             machine.wait_until_succeeds(f"pgrep -f \"{i}\"")
           machine.wait_until_succeeds("journalctl -b --grep 'Loaded applet menu@cinnamon.org'")
           machine.wait_until_succeeds("journalctl -b --grep 'calendar@cinnamon.org: Calendar events supported'")
@@ -90,18 +92,22 @@
           machine.sleep(datetime.timedelta(seconds=2))
           machine.screenshot("cinnamon_settings")
 
+      with subtest("Take a screenshot"):
+          machine.succeed("${su "gdbus call --session --dest org.cinnamon.Screenshot --object-path /org/cinnamon/Screenshot --method org.cinnamon.Screenshot.Screenshot false /tmp/cinnamon-screenshot.png false"} | grep -q true")
+          machine.succeed("test -s /tmp/cinnamon-screenshot.png")
+
       with subtest("Lock the screen"):
           machine.succeed("${su "cinnamon-screensaver-command -l >&2 &"}")
           machine.wait_until_succeeds("${su "cinnamon-screensaver-command -q"} | grep 'The screensaver is active'")
           machine.sleep(datetime.timedelta(seconds=2))
           machine.screenshot("cinnamon_screensaver")
-          machine.send_chars("${user.password}\n", delay=0.2)
+          machine.send_chars("${user.password}\n", delay=datetime.timedelta(seconds=0.2))
           machine.wait_until_succeeds("${su "cinnamon-screensaver-command -q"} | grep 'The screensaver is inactive'")
           machine.sleep(datetime.timedelta(seconds=2))
 
-      with subtest("Open GNOME Terminal"):
-          machine.succeed("${su "gnome-terminal"}")
-          machine.wait_until_succeeds("${eval "global.display.focus_window.wm_class"} | grep -i 'gnome-terminal'")
+      with subtest("Open Velocitty"):
+          machine.succeed("${su "velocitty >&2 &"}")
+          machine.wait_until_succeeds("${eval "global.display.focus_window.wm_class"} | grep -i 'velocitty'")
           machine.sleep(datetime.timedelta(seconds=2))
 
       with subtest("Open virtual keyboard"):
