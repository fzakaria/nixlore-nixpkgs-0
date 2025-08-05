From: "secufoe" <135814375+secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/udev: use udevadm from buildPackages to fix cross
Date: Tue, 05 Aug 2025 11:44:06 +0000
Message-ID: <431144.patch.98cbe9651906@nixpkgs.nixlore.dev>
In-Reply-To: <431144@nixpkgs.nixlore.dev>
References: <431144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431144/commits/98cbe9651906ab059c41aed9f4629ecbe420e53c
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/udev.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index c7890d11dd2d..ca9464d091c1 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -60,7 +60,7 @@ let
           # We only include the out output here to avoid needing to include all
           # other outputs in the installer tests as well
           # We only need the udevadm command anyway
-          pkgs.systemdMinimal.out
+          pkgs.buildPackages.systemdMinimal.out
         ];
       }
       ''
