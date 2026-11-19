From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] nixos/amazon-image: leave the boot loader installer out of read-only images
Date: Thu, 19 Nov 2026 21:21:46 +0000
Message-ID: <590611.patch.2c9452873b32@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/2c9452873b324ad7a84fce19b645157fa420fef6
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installer reached the system closure only through
switch-to-configuration, which embeds it as INSTALL_BOOTLOADER. Nothing
can switch generations on a read-only store, so turning switching off
removes the installer and its dependencies. Those include Nix itself
when nix.enable is false.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/maintainers/scripts/ec2/amazon-image.nix |  2 ++
 nixos/tests/ec2-image.nix                      | 11 +++++++----
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e196dfdadad9..2b0fd49c15bb 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -529,6 +529,8 @@ in
     nix.channel.enable = mkIf readOnlyStore (mkDefault false);
     # Nix chowns the store to its build group on start, which fails on a read-only store.
     nix.settings.build-users-group = mkIf readOnlyStore (mkDefault "");
+    # switch-to-configuration and the boot loader installer need a writable store.
+    system.switch.enable = mkIf readOnlyStore (mkDefault false);
 
     image.repart = {
       # Larger compression clusters make the image about 6% smaller.
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 3cd6d83fcb93..e060c33bd591 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -406,12 +406,15 @@ in
               fstype, options = machine.succeed("findmnt -n -o FSTYPE,OPTIONS /nix/store | tail -n1").split()
               assert fstype == "${storeFsType}", fstype
               assert "ro" in options.split(","), options
-              if store == "erofs" and nix_enabled:
-                  machine.succeed("echo test > /tmp/store-test")
-                  error = machine.fail("nix-store --add /tmp/store-test 2>&1")
-                  assert "Read-only file system" in error, error
+              if store == "erofs":
+                  machine.fail("test -e /run/current-system/bin/switch-to-configuration")
+                  if nix_enabled:
+                      machine.succeed("echo test > /tmp/store-test")
+                      error = machine.fail("nix-store --add /tmp/store-test 2>&1")
+                      assert "Read-only file system" in error, error
               if store == "erofs-overlay":
                   machine.succeed("findmnt -n -o FSTYPE /nix/.ro-store | grep -qx erofs")
+                  machine.succeed("test -x /run/current-system/bin/switch-to-configuration")
 
           with subtest("Clean boot"):
               failed = machine.succeed("systemctl list-units --failed --no-legend --plain").strip()
