From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/tests/cinnamon{,-wayland}: Fix warnings on sleep calls
Date: Sat, 14 Nov 2026 08:37:47 +0000
Message-ID: <588021.patch.b06a27c8ed42@nixpkgs.nixlore.dev>
In-Reply-To: <588021@nixpkgs.nixlore.dev>
References: <588021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588021/commits/b06a27c8ed4249e82654e08b0faf561ec99bf70e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cinnamon-wayland.nix |  5 +++--
 nixos/tests/cinnamon.nix         | 11 ++++++-----
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/cinnamon-wayland.nix b/nixos/tests/cinnamon-wayland.nix
index d26d50dd9dc6..d6a9ad524d00 100644
--- a/nixos/tests/cinnamon-wayland.nix
+++ b/nixos/tests/cinnamon-wayland.nix
@@ -36,6 +36,7 @@
         name: su "gdbus call --session -d org.Cinnamon -o /org/Cinnamon -m org.Cinnamon.Eval ${name}";
     in
     ''
+      import datetime
       machine.wait_for_unit("display-manager.service")
 
       with subtest("Wait for wayland server"):
@@ -71,7 +72,7 @@
           machine.succeed("${su "cinnamon-settings themes >&2 &"}")
           machine.wait_until_succeeds("${eval "global.display.focus_window.wm_class"} | grep -i 'cinnamon-settings'")
           machine.wait_for_text('(Style|Appearance|Color)')
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
           machine.screenshot("cinnamon_settings")
 
       with subtest("Check if screensaver works"):
@@ -83,7 +84,7 @@
       with subtest("Open GNOME Terminal"):
           machine.succeed("${su "dbus-launch gnome-terminal"}")
           machine.wait_until_succeeds("${eval "global.display.focus_window.wm_class"} | grep -i 'gnome-terminal'")
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
 
       # Only can be tested after opening the above apps.
       with subtest("Check if x-d-p actually starts"):
diff --git a/nixos/tests/cinnamon.nix b/nixos/tests/cinnamon.nix
index bdd4abd6c68d..6d00578de1c7 100644
--- a/nixos/tests/cinnamon.nix
+++ b/nixos/tests/cinnamon.nix
@@ -44,6 +44,7 @@
         name: su "gdbus call --session -d org.Cinnamon -o /org/Cinnamon -m org.Cinnamon.Eval ${name}";
     in
     ''
+      import datetime
       machine.wait_for_unit("display-manager.service")
 
       with subtest("Test if we can see username in slick-greeter"):
@@ -86,27 +87,27 @@
           machine.succeed("${su "cinnamon-settings themes >&2 &"}")
           machine.wait_until_succeeds("${eval "global.display.focus_window.wm_class"} | grep -i 'cinnamon-settings'")
           machine.wait_for_text('(Style|Appearance|Color)')
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
           machine.screenshot("cinnamon_settings")
 
       with subtest("Lock the screen"):
           machine.succeed("${su "cinnamon-screensaver-command -l >&2 &"}")
           machine.wait_until_succeeds("${su "cinnamon-screensaver-command -q"} | grep 'The screensaver is active'")
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
           machine.screenshot("cinnamon_screensaver")
           machine.send_chars("${user.password}\n", delay=0.2)
           machine.wait_until_succeeds("${su "cinnamon-screensaver-command -q"} | grep 'The screensaver is inactive'")
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
 
       with subtest("Open GNOME Terminal"):
           machine.succeed("${su "gnome-terminal"}")
           machine.wait_until_succeeds("${eval "global.display.focus_window.wm_class"} | grep -i 'gnome-terminal'")
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
 
       with subtest("Open virtual keyboard"):
           machine.succeed("${su "dbus-send --print-reply --dest=org.Cinnamon /org/Cinnamon org.Cinnamon.ToggleKeyboard"}")
           machine.wait_for_text('(Esc|123)')
-          machine.sleep(2)
+          machine.sleep(datetime.timedelta(seconds=2))
           machine.screenshot("cinnamon_virtual_keyboard")
 
       # Only can be tested after opening the above apps.
