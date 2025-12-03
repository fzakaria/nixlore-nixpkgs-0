From: "Marian Hammer" <marian.hammer@meetwise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/udev/hwdbBin: fix creation of hwdb.bin when no hwdb files are supplied
Date: Wed, 03 Dec 2025 11:40:53 +0000
Message-ID: <467459.patch.36c48f589f08@nixpkgs.nixlore.dev>
In-Reply-To: <467459@nixpkgs.nixlore.dev>
References: <467459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467459/commits/36c48f589f08890d5bcb45558d503963c99c611f
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If systemd-hwdb findes no .hwdb files it will skip creating the hwdb.bin database,
thus mv errors out.
---
 nixos/modules/services/hardware/udev.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 2a76e1a8b26f..d89a121d9633 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -189,6 +189,8 @@ let
         res="$(${pkgs.buildPackages.systemd}/bin/systemd-hwdb --root=$(pwd) update 2>&1)"
         echo "$res"
         [ -z "$(echo "$res" | egrep '^Error')" ]
+        # if no hwdb files where found then no hwdb.bin file will be created and move errors out
+        touch etc/udev/hwdb.bin
         mv etc/udev/hwdb.bin $out
       '';
 
