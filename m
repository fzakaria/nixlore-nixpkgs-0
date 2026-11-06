From: "Peter Marshall" <pm@petermarshall.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/repart-verity-store: default erofs block size to 4096
Date: Fri, 06 Nov 2026 18:51:04 +0000
Message-ID: <584122.patch.4cff3d75e401@nixpkgs.nixlore.dev>
In-Reply-To: <584122@nixpkgs.nixlore.dev>
References: <584122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584122/commits/4cff3d75e401095da59da623412c5e7010ad931b
X-GitHub-Login: petm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the upgrade to systemd 260.5, systemd-repart defaulted to a
sector size of 512 for erofs partitions, and mounting a verity-backed
store on boot would fail silently with a device timeout.

The offending change was made in upstream systemd commit
23058066e6c02fad124e9ad8c71d0854440bd586 (repart: pass
FileSystemSectorSize= to mkfs.erofs).

Fixes nixosTests.appliance-repart-image-verity-store.
---
 nixos/modules/image/repart-verity-store.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
index 600e436a165d..62f0bf7fbed8 100644
--- a/nixos/modules/image/repart-verity-store.nix
+++ b/nixos/modules/image/repart-verity-store.nix
@@ -114,6 +114,7 @@ in
           VerityMatchKey = lib.mkDefault verityMatchKey;
           Label = lib.mkDefault "store";
           Minimize = lib.mkDefault "best";
+          FileSystemSectorSize = lib.mkDefault 4096;
         };
       };
 
