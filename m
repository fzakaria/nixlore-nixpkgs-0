From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/filesystems-overlayfs: Test non-sysroot dependencies
Date: Sat, 18 Jul 2026 20:47:42 +0000
Message-ID: <543316.patch.23da0876dd93@nixpkgs.nixlore.dev>
In-Reply-To: <543316@nixpkgs.nixlore.dev>
References: <543316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543316/commits/23da0876dd932ff2b534804a6dbc2df0be31d61b
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/filesystems-overlayfs.nix | 53 ++++++++++++++++++++++++++-
 1 file changed, 52 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/filesystems-overlayfs.nix b/nixos/tests/filesystems-overlayfs.nix
index 79c75af81f1b..e008d275abe8 100644
--- a/nixos/tests/filesystems-overlayfs.nix
+++ b/nixos/tests/filesystems-overlayfs.nix
@@ -27,7 +27,44 @@ in
   nodes.machine =
     { config, pkgs, ... }:
     {
-      boot.initrd.systemd.enable = true;
+      boot.initrd.systemd = {
+        enable = true;
+        # The goal is to test that the /initrd-no-base-dir-overlay file
+        # system automatically gains a dependency on a mount unit for
+        # its lower dir, but we also want that lower dir to have a
+        # file in it. We can't just use a bind mount from a store
+        # path, because the initrd's store gets deleted by switch-root
+        # before the transition to stage 2, so files in it
+        # disappear. And we can't use a tmpfs mount unit and add files
+        # to it in a unit ordered in between the tmpfs and overlay,
+        # because that would interfere with the very dependency we're
+        # trying to test. So instead let's do both. Create a tmpfs to
+        # store the file, and then a simple bind mount can be the
+        # mount unit that we're testing for the overlay's dependency
+        # on.
+        services.create-lower = {
+          unitConfig.DefaultDependencies = false;
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+          };
+          script = ''
+            mkdir /tmpfs
+            mount -t tmpfs tmpfs /tmpfs
+            echo "initrd-no-base-dir" > /tmpfs/initrd-no-base-dir.txt
+          '';
+        };
+        mounts = [
+          {
+            type = "bind";
+            options = "bind";
+            what = "/tmpfs";
+            where = "/lower";
+            requires = [ "create-lower.service" ];
+            after = [ "create-lower.service" ];
+          }
+        ];
+      };
 
       virtualisation.fileSystems = {
         "/initrd-overlay" = {
@@ -38,6 +75,15 @@ in
           };
           neededForBoot = true;
         };
+        "/initrd-no-base-dir-overlay" = {
+          overlay = {
+            lowerdir = [ "/lower" ];
+            upperdir = "/run/upper";
+            workdir = "/run/work";
+            useStage1BaseDirectories = false;
+          };
+          neededForBoot = true;
+        };
         "/userspace-overlay" = {
           overlay = {
             lowerdir = [ userspaceLowerdir ];
@@ -69,6 +115,11 @@ in
       machine.succeed("touch /initrd-overlay/writable.txt")
       machine.succeed("findmnt --kernel --types overlay /initrd-overlay")
 
+    with subtest("Initrd overlay with non-sysroot dependencies"):
+      machine.wait_for_file("/initrd-no-base-dir-overlay/initrd-no-base-dir.txt", 5)
+      machine.succeed("touch /initrd-no-base-dir-overlay/writable.txt")
+      machine.succeed("findmnt --kernel --types overlay /initrd-no-base-dir-overlay")
+
     with subtest("Userspace overlay"):
       machine.wait_for_file("/userspace-overlay/userspace.txt", 5)
       machine.succeed("touch /userspace-overlay/writable.txt")
