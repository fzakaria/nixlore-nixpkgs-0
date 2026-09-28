From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.linux-builder-vz-store-gc: enable nix
Date: Mon, 28 Sep 2026 02:08:13 +0000
Message-ID: <567723.patch.7d00731c3149@nixpkgs.nixlore.dev>
In-Reply-To: <567723@nixpkgs.nixlore.dev>
References: <567723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567723/commits/7d00731c3149107d0cbe836345102aa659e76277
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test broke after https://github.com/NixOS/nixpkgs/pull/553728
removed nix tools from test VMs by default because the test actually
relies on them being present.
---
 nixos/tests/linux-builder-vz-store-gc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/linux-builder-vz-store-gc.nix b/nixos/tests/linux-builder-vz-store-gc.nix
index 93bf0c078ca9..2686ed4f798e 100644
--- a/nixos/tests/linux-builder-vz-store-gc.nix
+++ b/nixos/tests/linux-builder-vz-store-gc.nix
@@ -7,6 +7,8 @@
   name = "linux-builder-vz-store-gc";
 
   nodes.machine = {
+    nix.enable = true;
+
     virtualisation = {
       # Match the vz-vm drive order: the read-only store image is /dev/vda,
       # followed by the writable data disk at /dev/vdb.
