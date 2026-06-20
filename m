From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tmpfiles: fix layer inversion in activatable-script
Date: Sat, 20 Jun 2026 16:31:47 +0000
Message-ID: <533652.patch.a7497f0a576c@nixpkgs.nixlore.dev>
In-Reply-To: <533652@nixpkgs.nixlore.dev>
References: <533652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533652/commits/a7497f0a576c5f339f154fd425eec3db01271715
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/nix-daemon.nix          | 4 +++-
 nixos/modules/system/activation/activation-script.nix | 5 -----
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
index 97a5752bd35c..1960855fc80b 100644
--- a/nixos/modules/services/system/nix-daemon.nix
+++ b/nixos/modules/services/system/nix-daemon.nix
@@ -301,7 +301,9 @@ in
     (lib.mkIf cfg.enable {
       systemd.tmpfiles.rules = [
         "d  /nix/var                           0755 root root - -"
-        "L+ /nix/var/nix/gcroots/booted-system 0755 root root - /run/booted-system"
+        # Prevent the current configuration from being garbage-collected.
+        "L+ /nix/var/nix/gcroots/booted-system  - - - - /run/booted-system"
+        "L+ /nix/var/nix/gcroots/current-system - - - - /run/current-system"
         # Boot-time cleanup
         "R! /nix/var/nix/gcroots/tmp           -    -    -    - -"
         "R! /nix/var/nix/temproots             -    -    -    - -"
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 338fc1911c01..05ae992cbc11 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -277,11 +277,6 @@ in
     systemd.tmpfiles.rules = [
       "D /var/empty 0555 root root -"
       "h /var/empty - - - - +i"
-    ]
-    ++ lib.optionals config.nix.enable [
-      # Prevent the current configuration from being garbage-collected.
-      "d /nix/var/nix/gcroots -"
-      "L+ /nix/var/nix/gcroots/current-system - - - - /run/current-system"
     ];
 
     system.activationScripts.usrbinenv =
