From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/pantheon: Always use `pgrep -xf`
Date: Mon, 15 Sep 2025 23:56:26 +0000
Message-ID: <443289.patch.a9ce047de60d@nixpkgs.nixlore.dev>
In-Reply-To: <443289@nixpkgs.nixlore.dev>
References: <443289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443289/commits/a9ce047de60d1c22863ef2e20dbc4d2fe8696211
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make sure we are e.g. starting the correct GSD.
---
 nixos/tests/pantheon.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/pantheon.nix b/nixos/tests/pantheon.nix
index b44065ebacdb..336f84a061b4 100644
--- a/nixos/tests/pantheon.nix
+++ b/nixos/tests/pantheon.nix
@@ -75,11 +75,19 @@
           machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
       with subtest("Check if Pantheon components actually start"):
-          # We specifically check gsd-xsettings here since it is manually pulled up by gala.
-          # https://github.com/elementary/gala/pull/2140
-          for i in ["gala", "io.elementary.wingpanel", "io.elementary.dock", "gsd-media-keys", "gsd-xsettings", "io.elementary.desktop.agent-polkit"]:
-              machine.wait_until_succeeds(f"pgrep -f {i}")
-          machine.wait_until_succeeds("pgrep -xf ${pkgs.pantheon.elementary-files}/libexec/io.elementary.files.xdg-desktop-portal")
+          pgrep_list = [
+              "${pkgs.pantheon.gala}/bin/gala",
+              "io.elementary.wingpanel",
+              "io.elementary.dock",
+              "${pkgs.pantheon.gnome-settings-daemon}/libexec/gsd-media-keys",
+              # We specifically check gsd-xsettings here since it is manually pulled up by gala.
+              # https://github.com/elementary/gala/pull/2140
+              "${pkgs.pantheon.gnome-settings-daemon}/libexec/gsd-xsettings",
+              "${pkgs.pantheon.pantheon-agent-polkit}/libexec/policykit-1-pantheon/io.elementary.desktop.agent-polkit",
+              "${pkgs.pantheon.elementary-files}/libexec/io.elementary.files.xdg-desktop-portal"
+          ]
+          for i in pgrep_list:
+              machine.wait_until_succeeds(f"pgrep -xf {i}")
 
       with subtest("Check if various environment variables are set"):
           cmd = "xargs --null --max-args=1 echo < /proc/$(pgrep -xf ${pkgs.pantheon.gala}/bin/gala)/environ"
@@ -93,7 +101,7 @@
           machine.succeed(f"{cmd} | grep 'SSH_AUTH_SOCK' | grep 'gcr'")
 
       with subtest("Wait for elementary videos autostart"):
-          machine.wait_until_succeeds("pgrep -f io.elementary.videos")
+          machine.wait_until_succeeds("pgrep -xf /run/current-system/sw/bin/io.elementary.videos")
           machine.wait_for_text("No Videos Open")
           machine.screenshot("videos")
 
