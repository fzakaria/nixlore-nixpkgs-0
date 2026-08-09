From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/udisks2: add systemd hardnening
Date: Sun, 09 Aug 2026 13:00:56 +0000
Message-ID: <550777.patch.ac214ee0cc64@nixpkgs.nixlore.dev>
In-Reply-To: <550777@nixpkgs.nixlore.dev>
References: <550777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550777/commits/ac214ee0cc6442627df5f55f111fa01bf1edfb19
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardened and sandboxed the applications as much as possible,
with comments for some of the more non-obvious toggles.

This also changes the mode of `/var/lib/udisks2` from `755` to `700`,
since there doesn't seem to be anything interesting to other services
there (unlike `/run/udisks2`, which is seemingly read by `udisksctl`)
---
 nixos/modules/services/hardware/udisks2.nix | 48 +++++++++++++++++++--
 1 file changed, 44 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
index 02edf5c8c259..cc94e1345c51 100644
--- a/nixos/modules/services/hardware/udisks2.nix
+++ b/nixos/modules/services/hardware/udisks2.nix
@@ -98,10 +98,7 @@ in
 
     services.dbus.packages = [ cfg.package ];
 
-    systemd.tmpfiles.rules = [
-      "d /var/lib/udisks2 0755 root root -"
-    ]
-    ++ lib.optional cfg.mountOnMedia "D! /media 0755 root root -";
+    systemd.tmpfiles.rules = lib.optional cfg.mountOnMedia "D! /media 0755 root root -";
 
     services.udev.packages = [ cfg.package ];
 
@@ -110,6 +107,49 @@ in
     '';
 
     systemd.packages = [ cfg.package ];
+
+    systemd.services.udisks2 = {
+      after = lib.optionals cfg.mountOnMedia [ "systemd-tmpfiles-setup.service" ];
+      requires = lib.optionals cfg.mountOnMedia [ "systemd-tmpfiles-setup.service" ];
+
+      serviceConfig = {
+        User = "root";
+        Group = "root";
+
+        StateDirectory = "udisks2";
+        StateDirectoryMode = "0700";
+        RuntimeDirectory = "udisks2";
+        RuntimeDirectoryMode = "0755";
+
+        # A lot of the omitted Private*/Protect* settings would imply
+        # this to be true, which would have the daemon only mount disks
+        # inside its own sandbox and so breaking the main functionality.
+        PrivateMounts = false;
+
+        CapabilityBoundingSet = [
+          "CAP_SYS_ADMIN" # Needed for mount(2) and umount(2)
+        ];
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged @resources"
+          "@chown @mount"
+        ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        ProtectClock = true;
+        ProtectHostname = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_NETLINK" # Needed to talk to udev
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        UMask = "022";
+      };
+    };
   };
 
 }
