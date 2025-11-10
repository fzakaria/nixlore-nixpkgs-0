From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.lxc: fix lxc test
Date: Mon, 10 Nov 2025 01:40:18 +0000
Message-ID: <460219.patch.0cd29d61c556@nixpkgs.nixlore.dev>
In-Reply-To: <460219@nixpkgs.nixlore.dev>
References: <460219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460219/commits/0cd29d61c556567c7fceafff59c4725116867d0e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/virtualisation/lxc-instance-common.nix  |  7 ++++---
 nixos/tests/lxc/default.nix                         | 13 ++++++++++---
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/virtualisation/lxc-instance-common.nix b/nixos/modules/virtualisation/lxc-instance-common.nix
index d589ad8028dc..ff27b1931f8b 100644
--- a/nixos/modules/virtualisation/lxc-instance-common.nix
+++ b/nixos/modules/virtualisation/lxc-instance-common.nix
@@ -26,8 +26,9 @@
   services.openssh.enable = lib.mkDefault true;
   services.openssh.startWhenNeeded = lib.mkDefault true;
 
-  # As this is intended as a standalone image, undo some of the minimal profile stuff
-  documentation.enable = lib.mkDefault true;
-  documentation.nixos.enable = lib.mkDefault true;
+  # friendlier defaults than minimal profile provides
+  # but we can't use mkDefault since minimal uses it
+  documentation.enable = lib.mkOverride 890 true;
+  documentation.nixos.enable = lib.mkOverride 890 true;
   services.logrotate.enable = true;
 }
diff --git a/nixos/tests/lxc/default.nix b/nixos/tests/lxc/default.nix
index a4bbd4406e82..693f872ad093 100644
--- a/nixos/tests/lxc/default.nix
+++ b/nixos/tests/lxc/default.nix
@@ -6,11 +6,18 @@ import ../make-test-python.nix (
       configuration = {
         # Building documentation makes the test unnecessarily take a longer time:
         documentation.enable = lib.mkForce false;
+        documentation.nixos.enable = lib.mkForce false;
+        # including a channel forces images to be rebuilt on any changes
+        system.installer.channel.enable = lib.mkForce false;
       };
     };
 
-    lxc-image-metadata = releases.incusContainerMeta.${pkgs.stdenv.hostPlatform.system};
-    lxc-image-rootfs = releases.incusContainerImage.${pkgs.stdenv.hostPlatform.system};
+    lxc-image-metadata =
+      releases.incusContainerMeta.${pkgs.stdenv.hostPlatform.system}
+      + "/tarball/nixos-image-lxc-*-${pkgs.stdenv.hostPlatform.system}.tar.xz";
+    lxc-image-rootfs =
+      releases.containerTarball.${pkgs.stdenv.hostPlatform.system}
+      + "/tarball/nixos-image-lxc-*-${pkgs.stdenv.hostPlatform.system}.tar.xz";
 
   in
   {
@@ -109,7 +116,7 @@ import ../make-test-python.nix (
       machine.execute("su -- alice -c 'cp /etc/lxc/default.conf ~/.config/lxc/'")
       machine.execute("su -- alice -c 'cp /etc/lxc/lxc.conf ~/.config/lxc/'")
 
-      machine.succeed("su -- alice -c 'lxc-create -t local -n test -- --metadata ${lxc-image-metadata}/*/*.tar.xz --fstree ${lxc-image-rootfs}/*/*.tar.xz'")
+      machine.succeed("su -- alice -c 'lxc-create -t local -n test -- --metadata ${lxc-image-metadata} --fstree ${lxc-image-rootfs}'")
       machine.succeed("su -- alice -c 'lxc-start test'")
       machine.succeed("su -- alice -c 'lxc-stop test'")
 
