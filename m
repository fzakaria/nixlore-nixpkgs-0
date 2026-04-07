From: "Peter Marshall" <78369157+petm5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/repart: make user namespaces optional during build
Date: Tue, 07 Apr 2026 22:35:54 +0000
Message-ID: <507751.patch.222c4347855b@nixpkgs.nixlore.dev>
In-Reply-To: <507751@nixpkgs.nixlore.dev>
References: <507751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507751/commits/222c4347855b6decbcb582f7606a88f9baae22bf
X-GitHub-Login: petm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Container runtimes like Docker and Podman disable the unshare system
call as a security precaution. A hard-coded use of unshare prevents
repart-image from working in such sandboxed environments.

This change lets consumers opt out from remapping the root user on
the kernel side. It should be safe to disable if the image only uses
userspace tools, but may break images using kernel-space filesystem
drivers like btrfs.
---
 nixos/modules/image/repart-image.nix |  9 +++++++--
 nixos/modules/image/repart.nix       | 11 +++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
index b3458a414ba9..c82971a40606 100644
--- a/nixos/modules/image/repart-image.nix
+++ b/nixos/modules/image/repart-image.nix
@@ -41,6 +41,7 @@
   sectorSize,
   mkfsEnv ? { },
   createEmpty ? true,
+  useUnshare ? true,
 }:
 
 let
@@ -130,6 +131,8 @@ let
         "zeekstd --no-progress --frame-size 2M --compression-level ${toString compression.level}";
     }
     ."${compression.algorithm}";
+
+  fakerootCommand = if useUnshare then "unshare --map-root-user fakeroot" else "fakeroot";
 in
 stdenvNoCC.mkDerivation (
   finalAttrs:
@@ -151,9 +154,11 @@ stdenvNoCC.mkDerivation (
 
     nativeBuildInputs = [
       systemd
-      util-linux
       fakeroot
     ]
+    ++ lib.optionals useUnshare [
+      util-linux
+    ]
     ++ lib.optionals (compression.enable) [
       compressionPkg
     ]
@@ -204,7 +209,7 @@ stdenvNoCC.mkDerivation (
       runHook preBuild
 
       echo "Building image with systemd-repart..."
-      unshare --map-root-user fakeroot systemd-repart \
+      ${fakerootCommand} systemd-repart \
         ''${systemdRepartFlags[@]} \
         ${baseName}.raw \
         | tee repart-output.json
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 64a031ab0532..3b6291af34a9 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -210,6 +210,16 @@ in
         or 'auto' to determine the minimal size automatically";
     };
 
+    useUnshare = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Enables user namespace creation to simulate root-owned nodes during the
+        image building process, required by some filesystems like btrfs.
+        Disable if building in a restricted sandbox.
+      '';
+    };
+
     package = lib.mkPackageOption pkgs "systemd-repart" {
       # We use buildPackages so that repart images are built with the build
       # platform's systemd, allowing for cross-compiled systems to work.
@@ -391,6 +401,7 @@ in
                 imageSize
                 sectorSize
                 finalPartitions
+                useUnshare
                 ;
               inherit fileSystems definitionsDirectory mkfsEnv;
             };
