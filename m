From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/appliance-repart-image-verity-store: use virtualisation.diskImage
Date: Wed, 10 Sep 2025 18:35:39 +0000
Message-ID: <441851.patch.2996b8985760@nixpkgs.nixlore.dev>
In-Reply-To: <441851@nixpkgs.nixlore.dev>
References: <441851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441851/commits/2996b8985760b45ee5d2476c4bb8bead1d5c09de
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../appliance-repart-image-verity-store.nix   | 23 ++-----------------
 1 file changed, 2 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
index ef0fda4f780d..ac6aa4007607 100644
--- a/nixos/tests/appliance-repart-image-verity-store.nix
+++ b/nixos/tests/appliance-repart-image-verity-store.nix
@@ -67,6 +67,7 @@
         directBoot.enable = false;
         mountHostNixStore = false;
         useEFIBoot = true;
+        diskImage = "${config.system.build.finalImage}/${config.image.repart.imageFile}";
       };
 
       boot = {
@@ -86,28 +87,8 @@
     };
 
   testScript =
-    { nodes, ... }: # python
+    # python
     ''
-      import os
-      import subprocess
-      import tempfile
-
-      tmp_disk_image = tempfile.NamedTemporaryFile()
-
-      subprocess.run([
-        "${nodes.machine.virtualisation.qemu.package}/bin/qemu-img",
-        "create",
-        "-f",
-        "qcow2",
-        "-b",
-        "${nodes.machine.system.build.finalImage}/${nodes.machine.image.repart.imageFile}",
-        "-F",
-        "raw",
-        tmp_disk_image.name,
-      ])
-
-      os.environ['NIX_DISK_IMAGE'] = tmp_disk_image.name
-
       machine.wait_for_unit("default.target")
 
       with subtest("Running with volatile root"):
