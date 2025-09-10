From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/appliance-repart-image: use virtualisation.diskImage
Date: Wed, 10 Sep 2025 18:35:38 +0000
Message-ID: <441851.patch.5e069ba6d07c@nixpkgs.nixlore.dev>
In-Reply-To: <441851@nixpkgs.nixlore.dev>
References: <441851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441851/commits/5e069ba6d07ced492ac1e5f8ee7a0d89e66411cf
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/appliance-repart-image.nix | 24 +++---------------------
 1 file changed, 3 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/appliance-repart-image.nix b/nixos/tests/appliance-repart-image.nix
index d35654c56a64..91472cfede65 100644
--- a/nixos/tests/appliance-repart-image.nix
+++ b/nixos/tests/appliance-repart-image.nix
@@ -92,32 +92,14 @@ in
           };
         };
       };
+
+      # Use the store image path directly; qemu-vm.nix will handle making it writable
+      virtualisation.diskImage = "${config.system.build.image}/${config.image.repart.imageFile}";
     };
 
   testScript =
     { nodes, ... }:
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
-        "${nodes.machine.system.build.image}/${nodes.machine.image.repart.imageFile}",
-        "-F",
-        "raw",
-        tmp_disk_image.name,
-      ])
-
-      # Set NIX_DISK_IMAGE so that the qemu script finds the right disk image.
-      os.environ['NIX_DISK_IMAGE'] = tmp_disk_image.name
-
       os_release = machine.succeed("cat /etc/os-release")
       assert 'IMAGE_ID="${imageId}"' in os_release
       assert 'IMAGE_VERSION="${imageVersion}"' in os_release
