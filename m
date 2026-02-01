From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/tests/repart: use image.filePath instead of deprecated imageFile
Date: Sun, 01 Feb 2026 14:46:09 +0000
Message-ID: <485950.patch.4f193ff21b21@nixpkgs.nixlore.dev>
In-Reply-To: <485950@nixpkgs.nixlore.dev>
References: <485950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485950/commits/4f193ff21b214ffb6253eed0724150a704860a41
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/appliance-repart-image-verity-store.nix | 2 +-
 nixos/tests/appliance-repart-image.nix              | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
index ef0fda4f780d..5649740ff44d 100644
--- a/nixos/tests/appliance-repart-image-verity-store.nix
+++ b/nixos/tests/appliance-repart-image-verity-store.nix
@@ -100,7 +100,7 @@
         "-f",
         "qcow2",
         "-b",
-        "${nodes.machine.system.build.finalImage}/${nodes.machine.image.repart.imageFile}",
+        "${nodes.machine.system.build.finalImage}/${nodes.machine.image.filePath}",
         "-F",
         "raw",
         tmp_disk_image.name,
diff --git a/nixos/tests/appliance-repart-image.nix b/nixos/tests/appliance-repart-image.nix
index edad11043a84..bba163b463e4 100644
--- a/nixos/tests/appliance-repart-image.nix
+++ b/nixos/tests/appliance-repart-image.nix
@@ -109,7 +109,7 @@ in
         "-f",
         "qcow2",
         "-b",
-        "${nodes.machine.system.build.image}/${nodes.machine.image.repart.imageFile}",
+        "${nodes.machine.system.build.image}/${nodes.machine.image.filePath}",
         "-F",
         "raw",
         tmp_disk_image.name,
