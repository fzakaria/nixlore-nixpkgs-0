From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/tests: More temporary uaccess fixes"
Date: Wed, 22 Oct 2025 06:49:32 +0000
Message-ID: <454459.patch.d9e733ae4396@nixpkgs.nixlore.dev>
In-Reply-To: <454459@nixpkgs.nixlore.dev>
References: <454459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454459/commits/d9e733ae43966b9578f9537c749cc2601436c63b
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit df2e6853205ca30bb6a7726e751bb9ba1d9333e6.
---
 nixos/tests/budgie.nix           | 3 +--
 nixos/tests/cinnamon-wayland.nix | 3 +--
 nixos/tests/cinnamon.nix         | 3 +--
 nixos/tests/enlightenment.nix    | 3 +--
 nixos/tests/gnome-extensions.nix | 3 +--
 nixos/tests/gnome-flashback.nix  | 3 +--
 nixos/tests/gnome-xorg.nix       | 3 +--
 nixos/tests/gnome.nix            | 3 +--
 nixos/tests/lxqt.nix             | 3 +--
 nixos/tests/mate.nix             | 3 +--
 nixos/tests/pantheon.nix         | 3 +--
 nixos/tests/xfce-wayland.nix     | 3 +--
 nixos/tests/xfce.nix             | 3 +--
 13 files changed, 13 insertions(+), 26 deletions(-)

diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
index b003e1c65240..a6c40f6a9ab4 100644
--- a/nixos/tests/budgie.nix
+++ b/nixos/tests/budgie.nix
@@ -54,8 +54,7 @@
           machine.succeed("xauth merge ${user.home}/.Xauthority")
 
       with subtest("Check that logging in has given the user ownership of devices"):
-          # Change back to /dev/snd/timer after systemd-258.1
-          machine.succeed("getfacl -p /dev/dri/card0 | grep -q ${user.name}")
+          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
       with subtest("Check if Budgie session components actually start"):
           for i in ["budgie-daemon", "budgie-panel", "budgie-wm", "budgie-desktop-view", "gsd-media-keys"]:
diff --git a/nixos/tests/cinnamon-wayland.nix b/nixos/tests/cinnamon-wayland.nix
index e4118d82f4dd..d19ac920b388 100644
--- a/nixos/tests/cinnamon-wayland.nix
+++ b/nixos/tests/cinnamon-wayland.nix
@@ -42,8 +42,7 @@
           machine.wait_for_file("/run/user/${toString user.uid}/wayland-0")
 
       with subtest("Check that logging in has given the user ownership of devices"):
-          # Change back to /dev/snd/timer after systemd-258.1
-          machine.succeed("getfacl -p /dev/dri/card0 | grep -q ${user.name}")
+          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
       with subtest("Wait for the Cinnamon shell"):
           # Correct output should be (true, '2')
diff --git a/nixos/tests/cinnamon.nix b/nixos/tests/cinnamon.nix
index 1f8fb683efc7..9ff43a8dbbb7 100644
--- a/nixos/tests/cinnamon.nix
+++ b/nixos/tests/cinnamon.nix
@@ -53,8 +53,7 @@
           machine.succeed("xauth merge ${user.home}/.Xauthority")
 
       with subtest("Check that logging in has given the user ownership of devices"):
-          # Change back to /dev/snd/timer after systemd-258.1
-          machine.succeed("getfacl -p /dev/dri/card0 | grep -q ${user.name}")
+          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
       with subtest("Wait for the Cinnamon shell"):
           # Correct output should be (true, '2')
diff --git a/nixos/tests/enlightenment.nix b/nixos/tests/enlightenment.nix
index 41dfc754e7fe..77e731feddbf 100644
--- a/nixos/tests/enlightenment.nix
+++ b/nixos/tests/enlightenment.nix
@@ -42,8 +42,7 @@
           machine.succeed("xauth merge ${user.home}/.Xauthority")
 
       with subtest("Check that logging in has given the user ownership of devices"):
-          # Change back to /dev/snd/timer after systemd-258.1
-          machine.succeed("getfacl -p /dev/dri/card0 | grep -q ${user.name}")
+          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
       with subtest("First time wizard"):
           machine.wait_for_text("Default")  # Language
diff --git a/nixos/tests/gnome-extensions.nix b/nixos/tests/gnome-extensions.nix
index 66003daa09d9..bde20a8c95aa 100644
--- a/nixos/tests/gnome-extensions.nix
+++ b/nixos/tests/gnome-extensions.nix
@@ -105,8 +105,7 @@
           # wait for alice to be logged in
           machine.wait_for_unit("default.target", "${user.name}")
           # check that logging in has given the user ownership of devices
-          # Change back to /dev/snd/timer after systemd-258.1
-          assert "alice" in machine.succeed("getfacl -p /dev/dri/card0")
+          assert "alice" in machine.succeed("getfacl -p /dev/snd/timer")
 
       with subtest("Wait for GNOME Shell"):
           # correct output should be (true, 'false')
diff --git a/nixos/tests/gnome-flashback.nix b/nixos/tests/gnome-flashback.nix
index 46cb6402bbb1..6df6e621995e 100644
--- a/nixos/tests/gnome-flashback.nix
+++ b/nixos/tests/gnome-flashback.nix
@@ -46,8 +46,7 @@
           machine.wait_for_file("${xauthority}")
           machine.succeed("xauth merge ${xauthority}")
           # Check that logging in has given the user ownership of devices
-          # Change back to /dev/snd/timer after systemd-258.1
-          assert "alice" in machine.succeed("getfacl -p /dev/dri/card0")
+          assert "alice" in machine.succeed("getfacl -p /dev/snd/timer")
 
       with subtest("Wait for Metacity"):
           machine.wait_until_succeeds("pgrep metacity")
diff --git a/nixos/tests/gnome-xorg.nix b/nixos/tests/gnome-xorg.nix
index 9e9fdc9bdb9f..82d3bf3e08ce 100644
--- a/nixos/tests/gnome-xorg.nix
+++ b/nixos/tests/gnome-xorg.nix
@@ -83,8 +83,7 @@
           machine.wait_for_file("${xauthority}")
           machine.succeed("xauth merge ${xauthority}")
           # Check that logging in has given the user ownership of devices
-          # Change back to /dev/snd/timer after systemd-258.1
-          assert "alice" in machine.succeed("getfacl -p /dev/dri/card0")
+          assert "alice" in machine.succeed("getfacl -p /dev/snd/timer")
 
       with subtest("Wait for GNOME Shell"):
           # correct output should be (true, 'false')
diff --git a/nixos/tests/gnome.nix b/nixos/tests/gnome.nix
index 0bb2e7061133..4d1b4c71ecd2 100644
--- a/nixos/tests/gnome.nix
+++ b/nixos/tests/gnome.nix
@@ -76,8 +76,7 @@
           # wait for alice to be logged in
           machine.wait_for_unit("default.target", "${user.name}")
           # check that logging in has given the user ownership of devices
-          # Change back to /dev/snd/timer after systemd-258.1
-          assert "alice" in machine.succeed("getfacl -p /dev/dri/card0")
+          assert "alice" in machine.succeed("getfacl -p /dev/snd/timer")
 
       with subtest("Wait for GNOME Shell"):
           # correct output should be (true, 'false')
diff --git a/nixos/tests/lxqt.nix b/nixos/tests/lxqt.nix
index a7b8120016aa..595b6dc3f9ba 100644
--- a/nixos/tests/lxqt.nix
+++ b/nixos/tests/lxqt.nix
@@ -42,8 +42,7 @@
           machine.succeed("su - ${user.name} -c 'xauth merge /tmp/xauth_*'")
 
       with subtest("Check that logging in has given the user ownership of devices"):
-          # Change back to /dev/snd/timer after systemd-258.1
-          machine.succeed("getfacl -p /dev/dri/card0 | grep -q ${user.name}")
+          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
       with subtest("Check if LXQt components actually start"):
           for i in ["openbox", "lxqt-session", "pcmanfm-qt", "lxqt-panel", "lxqt-runner"]:
diff --git a/nixos/tests/mate.nix b/nixos/tests/mate.nix
index 81948d5a1ae1..45fd877c1ca4 100644
--- a/nixos/tests/mate.nix
+++ b/nixos/tests/mate.nix
@@ -41,8 +41,7 @@
           machine.succeed("xauth merge ${user.home}/.Xauthority")
 
       with subtest("Check that logging in has given the user ownership of devices"):
-          # Change back to /dev/snd/timer after systemd-258.1
-          machine.succeed("getfacl -p /dev/dri/card0 | grep -q ${user.name}")
+          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
       with subtest("Check if MATE session components actually start"):
           machine.wait_until_succeeds("pgrep marco")
diff --git a/nixos/tests/pantheon.nix b/nixos/tests/pantheon.nix
index 3e24bff88527..336f84a061b4 100644
--- a/nixos/tests/pantheon.nix
+++ b/nixos/tests/pantheon.nix
@@ -72,8 +72,7 @@
           machine.wait_for_file("/run/user/${toString user.uid}/wayland-0")
 
       with subtest("Check that logging in has given the user ownership of devices"):
-          # Change back to /dev/snd/timer after systemd-258.1
-          machine.succeed("getfacl -p /dev/dri/card0 | grep -q ${user.name}")
+          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
       with subtest("Check if Pantheon components actually start"):
           pgrep_list = [
diff --git a/nixos/tests/xfce-wayland.nix b/nixos/tests/xfce-wayland.nix
index 061efa002327..17defe1b4d26 100644
--- a/nixos/tests/xfce-wayland.nix
+++ b/nixos/tests/xfce-wayland.nix
@@ -39,8 +39,7 @@
         machine.wait_for_file("/run/user/${toString user.uid}/wayland-0")
 
       with subtest("Check that logging in has given the user ownership of devices"):
-        # Change back to /dev/snd/timer after systemd-258.1
-        machine.succeed("getfacl -p /dev/dri/card0 | grep -q ${user.name}")
+        machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
       with subtest("Check if Xfce components actually start"):
         for p in ["labwc", "xfdesktop", "xfce4-notifyd", "xfconfd", "xfce4-panel"]:
diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index cdd1f3ffc676..0b88fb18870f 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -38,8 +38,7 @@
         machine.succeed("xauth merge ${user.home}/.Xauthority")
 
       with subtest("Check that logging in has given the user ownership of devices"):
-        # Change back to /dev/snd/timer after systemd-258.1
-        machine.succeed("getfacl -p /dev/dri/card0 | grep -q ${user.name}")
+        machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
       with subtest("Check if Xfce components actually start"):
         machine.wait_for_window("xfce4-panel")
