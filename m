From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/lxd-image-server: use incus instead of lxd
Date: Tue, 09 Sep 2025 02:51:29 +0000
Message-ID: <441370.patch.fabeeecdbc0e@nixpkgs.nixlore.dev>
In-Reply-To: <441370@nixpkgs.nixlore.dev>
References: <441370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441370/commits/fabeeecdbc0e6373700854f0fbcdcfc2feb8c609
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lxd-image-server.nix | 45 ++++++++++++++++----------------
 1 file changed, 22 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/lxd-image-server.nix b/nixos/tests/lxd-image-server.nix
index 498f17ef56a2..6b6fafbfb9be 100644
--- a/nixos/tests/lxd-image-server.nix
+++ b/nixos/tests/lxd-image-server.nix
@@ -1,15 +1,20 @@
 { pkgs, lib, ... }:
 
 let
-  lxd-image = import ../release.nix {
+  incus-image = import ../release.nix {
     configuration = {
       # Building documentation makes the test unnecessarily take a longer time:
       documentation.enable = lib.mkForce false;
     };
   };
 
-  lxd-image-metadata = lxd-image.lxdContainerMeta.${pkgs.stdenv.hostPlatform.system};
-  lxd-image-rootfs = lxd-image.lxdContainerImage.${pkgs.stdenv.hostPlatform.system};
+  incus-image-metadata =
+    incus-image.incusContainerMeta.${pkgs.stdenv.hostPlatform.system}
+    + "/tarball/nixos-image-lxc-*-${pkgs.stdenv.hostPlatform.system}.tar.xz";
+
+  incus-image-rootfs =
+    incus-image.incusContainerImage.${pkgs.stdenv.hostPlatform.system}
+    + "/nixos-lxc-image-${pkgs.stdenv.hostPlatform.system}.squashfs";
 
 in
 {
@@ -31,10 +36,12 @@ in
         memorySize = 2048;
         diskSize = 4096;
 
-        lxc.lxcfs.enable = true;
-        lxd.enable = true;
+        incus.enable = true;
       };
 
+      # incus requires
+      networking.nftables.enable = true;
+
       security.pki.certificates = [
         (builtins.readFile ./common/acme/server/ca.cert.pem)
       ];
@@ -64,37 +71,29 @@ in
 
   testScript = ''
     machine.wait_for_unit("sockets.target")
-    machine.wait_for_unit("lxd.service")
-    machine.wait_for_file("/var/lib/lxd/unix.socket")
-
-    # Wait for lxd to settle
-    machine.succeed("lxd waitready")
+    machine.wait_for_unit("incus.service")
 
-    # lxd expects the pool's directory to already exist
-    machine.succeed("mkdir /var/lxd-pool")
-
-    machine.succeed(
-        "lxd init --minimal"
-    )
+    machine.succeed("incus admin waitready")
+    machine.succeed("incus admin init --minimal")
 
     machine.succeed(
-        "lxc image import ${lxd-image-metadata}/*/*.tar.xz ${lxd-image-rootfs}/*/*.tar.xz --alias nixos"
+        "incus image import ${incus-image-metadata} ${incus-image-rootfs} --alias nixos"
     )
 
     loc = "/var/www/simplestreams/images/iats/nixos/amd64/default/v1"
 
     with subtest("push image to server"):
-        machine.succeed("lxc launch nixos test")
+        machine.succeed("incus launch nixos test")
         machine.sleep(5)
-        machine.succeed("lxc stop -f test")
-        machine.succeed("lxc publish --public test --alias=testimg")
-        machine.succeed("lxc image export testimg")
+        machine.succeed("incus stop -f test")
+        machine.succeed("incus publish --public test --alias=testimg")
+        machine.succeed("incus image export testimg")
         machine.succeed("ls >&2")
         machine.succeed("mkdir -p " + loc)
         machine.succeed("mv *.tar.gz " + loc)
 
     with subtest("pull image from server"):
-        machine.succeed("lxc remote add img https://acme.test --protocol=simplestreams")
-        machine.succeed("lxc image list img: >&2")
+        machine.succeed("incus remote add img https://acme.test --protocol=simplestreams")
+        machine.succeed("incus image list img: >&2")
   '';
 }
