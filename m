From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/budgie: Fix flaky test
Date: Tue, 29 Sep 2026 12:41:16 +0000
Message-ID: <568241.patch.d0adc54e3cc5@nixpkgs.nixlore.dev>
In-Reply-To: <568241@nixpkgs.nixlore.dev>
References: <568241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568241/commits/d0adc54e3cc547c0b13f06977475fd270086596a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Only send key after CurrentLayout is published.
* BCC's default panel changed from Network to Introduction.
---
 nixos/tests/budgie.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
index b1aa2798e8b0..433c567711da 100644
--- a/nixos/tests/budgie.nix
+++ b/nixos/tests/budgie.nix
@@ -67,6 +67,9 @@
           machine.succeed(f"{cmd} | grep 'SSH_AUTH_SOCK' | grep 'gcr'")
 
       with subtest("Open run dialog"):
+          machine.wait_for_console_text("Monitoring /home/${user.name}/.config/budgie-desktop/labwc/environment for keyboard layout changes")
+          machine.wait_for_console_text("Published CurrentLayout=us")
+          machine.sleep(2)
           machine.send_key("alt-f2")
           machine.wait_until_succeeds("pgrep -xf budgie-run-dialog")
           machine.sleep(2)
@@ -76,7 +79,7 @@
       with subtest("Open Budgie Control Center"):
           machine.succeed("su - ${user.name} -c '${env} budgie-control-center >&2 &'")
           machine.wait_until_succeeds("su - ${user.name} -c '${env} wlrctl toplevel list | grep org.buddiesofbudgie.ControlCenter'")
-          machine.wait_for_text("Network|Ethernet|Control|Connected")
+          machine.wait_for_text(r"(Network|Introduction|Privacy)")
 
       with subtest("Open GNOME terminal"):
           machine.succeed("su - ${user.name} -c '${env} gnome-terminal >&2 &'")
