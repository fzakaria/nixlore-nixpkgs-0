From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot.initrd.luks.devices.<name>: add skipIfMissing option
Date: Sun, 24 May 2026 17:34:29 +0000
Message-ID: <523694.patch.c50134442d97@nixpkgs.nixlore.dev>
In-Reply-To: <523694@nixpkgs.nixlore.dev>
References: <523694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523694/commits/c50134442d977dfb18b16bbe5022fe5fde49176e
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 29 ++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 18116432d358..2ecc8c0066a8 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -168,10 +168,20 @@ let
     ''
       # Wait for luksRoot (and optionally keyFile and/or header) to appear, e.g.
       # if on a USB drive.
-      wait_target "device" ${dev.device} || die "${dev.device} is unavailable"
+      wait_target "device" ${dev.device} || ${
+        if dev.skipIfMissing then
+          ''echo "WARNING: ${dev.device} is unavailable, skipping LUKS device ${dev.name}"; true''
+        else
+          ''die "${dev.device} is unavailable"''
+      }
 
       ${optionalString (dev.header != null) ''
-        wait_target "header" ${dev.header} || die "${dev.header} is unavailable"
+        wait_target "header" ${dev.header} || ${
+          if dev.skipIfMissing then
+            ''echo "WARNING: header ${dev.header} is unavailable, skipping LUKS device ${dev.name}"; true''
+          else
+            ''die "${dev.header} is unavailable"''
+        }
       ''}
 
       try_empty_passphrase() {
@@ -832,6 +842,21 @@ in
                   '';
                 };
 
+                skipIfMissing = mkOption {
+                  default = false;
+                  type = types.bool;
+                  description = ''
+                    If the device (or its detached header) is not available after
+                    the wait period, skip it and continue booting instead of
+                    aborting. Useful for optional or removable encrypted devices
+                    that should not block the boot process when absent.
+
+                    Note: enabling this means the device will silently remain
+                    locked if it is missing; make sure your system can boot
+                    without it.
+                  '';
+                };
+
                 gpgCard = mkOption {
                   default = null;
                   description = ''
