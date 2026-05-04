From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/61] nixosTests.cloud-init: fix hostname
Date: Mon, 04 May 2026 20:33:46 +0000
Message-ID: <516623.patch.bdde743d2d34@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/bdde743d2d347cb90de3d02eda5777364b4bc8e2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cloud-init-hostname.nix | 2 +-
 nixos/tests/cloud-init.nix          | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/cloud-init-hostname.nix b/nixos/tests/cloud-init-hostname.nix
index 0f0c0b20d426..2d44e8598239 100644
--- a/nixos/tests/cloud-init-hostname.nix
+++ b/nixos/tests/cloud-init-hostname.nix
@@ -27,7 +27,7 @@ in
     illustris
   ];
 
-  nodes.machine2 =
+  nodes.unnamed =
     { ... }:
     {
       virtualisation.qemu.options = [
diff --git a/nixos/tests/cloud-init.nix b/nixos/tests/cloud-init.nix
index 7c8b1c80e251..50da2934ea23 100644
--- a/nixos/tests/cloud-init.nix
+++ b/nixos/tests/cloud-init.nix
@@ -60,7 +60,7 @@ in
     lewo
     illustris
   ];
-  nodes.machine = {
+  nodes.unnamed = {
     virtualisation.qemu.options = [
       "-cdrom"
       "${metadataDrive}/metadata.iso"
