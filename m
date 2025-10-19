From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rngd: remove file, move warning to `rename.nix`
Date: Sun, 19 Oct 2025 12:25:12 +0000
Message-ID: <453520.patch.5252726226bc@nixpkgs.nixlore.dev>
In-Reply-To: <453520@nixpkgs.nixlore.dev>
References: <453520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453520/commits/5252726226bc6762f983cbb2a12812bbba579256
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix   |  1 -
 nixos/modules/rename.nix        |  6 ++++++
 nixos/modules/security/rngd.nix | 21 ---------------------
 3 files changed, 6 insertions(+), 22 deletions(-)
 delete mode 100644 nixos/modules/security/rngd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 457d7923fd63..3b925039ebc7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -397,7 +397,6 @@
   ./security/pam_mount.nix
   ./security/please.nix
   ./security/polkit.nix
-  ./security/rngd.nix
   ./security/rtkit.nix
   ./security/soteria.nix
   ./security/sudo-rs.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index aede85d7eee8..ec42bfbeb022 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -411,6 +411,12 @@ in
     (mkRemovedOptionModule [ "services" "simplesamlphp" ] ''
       services.simplesamlphp has been vulnerable and unmaintained in nixpkgs.
     '')
+    (mkRemovedOptionModule [ "security" "rngd" ] ''
+      rngd is not necessary for any device that the kernel recognises
+      as an hardware RNG, as it will automatically run the krngd task
+      to periodically collect random data from the device and mix it
+      into the kernel's RNG.
+    '')
     # Do NOT add any option renames here, see top of the file
   ];
 }
diff --git a/nixos/modules/security/rngd.nix b/nixos/modules/security/rngd.nix
deleted file mode 100644
index 63636da4b290..000000000000
--- a/nixos/modules/security/rngd.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, ... }:
-let
-  removed =
-    k:
-    lib.mkRemovedOptionModule [
-      "security"
-      "rngd"
-      k
-    ];
-in
-{
-  imports = [
-    (removed "enable" ''
-      rngd is not necessary for any device that the kernel recognises
-      as an hardware RNG, as it will automatically run the krngd task
-      to periodically collect random data from the device and mix it
-      into the kernel's RNG.
-    '')
-    (removed "debug" "The rngd module was removed, so its debug option does nothing.")
-  ];
-}
