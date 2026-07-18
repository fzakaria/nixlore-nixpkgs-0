From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/filesystems-overlayfs: Remove redundant test
Date: Sat, 18 Jul 2026 20:47:39 +0000
Message-ID: <543316.patch.f7f65e154b62@nixpkgs.nixlore.dev>
In-Reply-To: <543316@nixpkgs.nixlore.dev>
References: <543316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543316/commits/f7f65e154b62e895e6c807c7b44661516b724641
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test doesn't actually test anything, because
`useStage1BaseDirectories` has no effect for file systems that don't
match `fsNeededForBoot`. It will be replaced with a test that does.
---
 nixos/tests/filesystems-overlayfs.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/nixos/tests/filesystems-overlayfs.nix b/nixos/tests/filesystems-overlayfs.nix
index f79f45187be9..79c75af81f1b 100644
--- a/nixos/tests/filesystems-overlayfs.nix
+++ b/nixos/tests/filesystems-overlayfs.nix
@@ -38,14 +38,6 @@ in
           };
           neededForBoot = true;
         };
-        "/initrd-real-root-overlay" = {
-          overlay = {
-            lowerdir = [ userspaceLowerdir ];
-            upperdir = "/run/upper"; # from initrd
-            workdir = "/run/work"; # from initrd
-            useStage1BaseDirectories = false;
-          };
-        };
         "/userspace-overlay" = {
           overlay = {
             lowerdir = [ userspaceLowerdir ];
@@ -77,11 +69,6 @@ in
       machine.succeed("touch /initrd-overlay/writable.txt")
       machine.succeed("findmnt --kernel --types overlay /initrd-overlay")
 
-    with subtest("Userspace overlay with upper/workdir in initrd"):
-      machine.wait_for_file("/initrd-real-root-overlay/userspace.txt", 5)
-      machine.succeed("touch /initrd-real-root-overlay/writable.txt")
-      machine.succeed("findmnt --kernel --types overlay /initrd-real-root-overlay")
-
     with subtest("Userspace overlay"):
       machine.wait_for_file("/userspace-overlay/userspace.txt", 5)
       machine.succeed("touch /userspace-overlay/writable.txt")
