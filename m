From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/systems/platforms: Drop powernv extraConfig
Date: Wed, 01 Oct 2025 14:51:02 +0000
Message-ID: <447752.patch.2a6945e55370@nixpkgs.nixlore.dev>
In-Reply-To: <447752@nixpkgs.nixlore.dev>
References: <447752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447752/commits/2a6945e55370a8673e67e8a0221826503e282c31
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Settings are covered by ppc64 changes in common-config.
---
 lib/systems/platforms.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 225ad16bfdc4..81baea4fdb76 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -33,16 +33,6 @@ rec {
       baseConfig = "powernv_defconfig";
       target = "vmlinux";
       autoModules = true;
-      # avoid driver/FS trouble arising from unusual page size
-      extraConfig = ''
-        PPC_64K_PAGES n
-        PPC_4K_PAGES y
-        IPV6 y
-
-        ATA_BMDMA y
-        ATA_SFF y
-        VIRTIO_MENU y
-      '';
     };
   };
 
