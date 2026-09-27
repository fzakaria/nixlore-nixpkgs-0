From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests: migrate testScript's to use .start_and_allow_reboot()
Date: Sun, 27 Sep 2026 16:46:34 +0000
Message-ID: <567558.patch.1ace66179cb2@nixpkgs.nixlore.dev>
In-Reply-To: <567558@nixpkgs.nixlore.dev>
References: <567558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567558/commits/1ace66179cb26d7b38a56f7067bad343041880ec
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which was introduced in the former commit
---
 nixos/tests/activation/nix-channel.nix                | 2 +-
 nixos/tests/login-nosuid.nix                          | 2 +-
 nixos/tests/login.nix                                 | 2 +-
 nixos/tests/qbittorrent.nix                           | 4 ++--
 nixos/tests/rauc.nix                                  | 2 +-
 nixos/tests/scion/freestanding-deployment/default.nix | 5 ++++-
 nixos/tests/systemd-boot.nix                          | 4 ++--
 nixos/tests/systemd-repart.nix                        | 2 +-
 nixos/tests/systemd.nix                               | 2 +-
 nixos/tests/tzpfms.nix                                | 2 +-
 10 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/activation/nix-channel.nix b/nixos/tests/activation/nix-channel.nix
index 4452a89bdb74..4526bfa22de3 100644
--- a/nixos/tests/activation/nix-channel.nix
+++ b/nixos/tests/activation/nix-channel.nix
@@ -13,7 +13,7 @@
   testScript =
     { nodes, ... }:
     ''
-      machine.start(allow_reboot=True)
+      machine.start_and_allow_reboot()
 
       assert machine.succeed("cat /root/.nix-channels") == "${nodes.machine.system.defaultChannel} nixos\n"
 
diff --git a/nixos/tests/login-nosuid.nix b/nixos/tests/login-nosuid.nix
index bf1299a00654..b8d5dd69e2f6 100644
--- a/nixos/tests/login-nosuid.nix
+++ b/nixos/tests/login-nosuid.nix
@@ -40,7 +40,7 @@
     };
 
   testScript = ''
-    machine.start(allow_reboot = True)
+    machine.start_and_allow_reboot()
 
     machine.wait_for_unit("multi-user.target")
     machine.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
diff --git a/nixos/tests/login.nix b/nixos/tests/login.nix
index 0eb0f8bf6ee3..fb5563044d27 100644
--- a/nixos/tests/login.nix
+++ b/nixos/tests/login.nix
@@ -19,7 +19,7 @@
     };
 
   testScript = ''
-    machine.start(allow_reboot = True)
+    machine.start_and_allow_reboot()
 
     machine.wait_for_unit("multi-user.target")
     machine.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix
index 8b322af746da..0682e56b5181 100644
--- a/nixos/tests/qbittorrent.nix
+++ b/nixos/tests/qbittorrent.nix
@@ -79,8 +79,8 @@
       serverConfigChange = "${declarativeSpecPath}/serverConfigChange";
     in
     ''
-      simple.start(allow_reboot=True)
-      declarative.start(allow_reboot=True)
+      simple.start_and_allow_reboot()
+      declarative.start_and_allow_reboot()
 
 
       def test_webui(machine, port):
diff --git a/nixos/tests/rauc.nix b/nixos/tests/rauc.nix
index b5db80d2d29a..33cbc2f9f22d 100644
--- a/nixos/tests/rauc.nix
+++ b/nixos/tests/rauc.nix
@@ -231,7 +231,7 @@
         rauc('status', 'mark-active', name(slot))
         wait_rauc(slot, '--arg', 'slot', slot, '.boot_primary as $primary | .slots[] | to_entries[] | select(.key == $primary) | .value.bootname')
 
-      machine.start(allow_reboot=True)
+      machine.start_and_allow_reboot()
       machine.wait_for_unit('multi-user.target')
 
       for (a, b, image, update) in (('a', 'b', 'a', ""), ('b', 'a', 'b', 'c'), ('a', 'b', 'c', "")):
diff --git a/nixos/tests/scion/freestanding-deployment/default.nix b/nixos/tests/scion/freestanding-deployment/default.nix
index e49887ddcb47..f4499e164cf2 100644
--- a/nixos/tests/scion/freestanding-deployment/default.nix
+++ b/nixos/tests/scion/freestanding-deployment/default.nix
@@ -145,7 +145,10 @@ in
       # Functions to avoid many for loops
       def start(allow_reboot=False):
           for i in vms:
-              i.start(allow_reboot=allow_reboot)
+              if allow_reboot:
+                  i.start_and_allow_reboot()
+              else:
+                  i.start()
 
       def wait_for_unit(service_name):
           for i in vms:
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 2d24c5a12555..b9163cd8c8cf 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -297,7 +297,7 @@ in
         in
         #python
         ''
-          machine.start(allow_reboot=True)
+          machine.start_and_allow_reboot()
           machine.wait_for_unit("multi-user.target")
 
           machine.succeed("sbctl create-keys")
@@ -834,7 +834,7 @@ in
           bad = "${bad}"
           unused = "${unused}"
 
-          machine.start(allow_reboot=True)
+          machine.start_and_allow_reboot()
 
           # Ensure we booted using an entry with counters enabled
           machine.succeed(
diff --git a/nixos/tests/systemd-repart.nix b/nixos/tests/systemd-repart.nix
index ebc487a8c1bc..cc518a02a937 100644
--- a/nixos/tests/systemd-repart.nix
+++ b/nixos/tests/systemd-repart.nix
@@ -355,7 +355,7 @@ in
           sizeDiff = "+64M";
         }}
 
-        machine.start(allow_reboot=True)
+        machine.start_and_allow_reboot()
         machine.wait_for_unit("default.target")
 
         first_uuid = machine.succeed("blkid -s UUID -o value /dev/disk/by-label/state")
diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index b04b288e8939..8f218247b0b7 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -105,7 +105,7 @@
       import re
       import subprocess
 
-      machine.start(allow_reboot=True)
+      machine.start_and_allow_reboot()
 
       # Will not succeed unless ConditionFirstBoot=yes
       machine.wait_for_unit("first-boot-complete.target")
diff --git a/nixos/tests/tzpfms.nix b/nixos/tests/tzpfms.nix
index 8bd9131140ec..ad45de9eb7b9 100644
--- a/nixos/tests/tzpfms.nix
+++ b/nixos/tests/tzpfms.nix
@@ -80,7 +80,7 @@
   testScript = /* python */ ''
     datasets = ["boot", "data"]
 
-    machine.start(allow_reboot=True)
+    machine.start_and_allow_reboot()
 
     machine.wait_for_unit("multi-user.target")
 
