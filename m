From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/facter/graphics/amd: amd gpu uses amdgpu instead of modesetting
Date: Sat, 17 Jan 2026 12:31:48 +0000
Message-ID: <481010.patch.400f21a3620a@nixpkgs.nixlore.dev>
In-Reply-To: <481010@nixpkgs.nixlore.dev>
References: <481010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481010/commits/400f21a3620a5ecd4fd2a7f0835500c87686b2e9
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/graphics/amd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/facter/graphics/amd.nix b/nixos/modules/hardware/facter/graphics/amd.nix
index b2ec114677a0..8942151a5c1b 100644
--- a/nixos/modules/hardware/facter/graphics/amd.nix
+++ b/nixos/modules/hardware/facter/graphics/amd.nix
@@ -13,6 +13,6 @@ in
     };
   };
   config = lib.mkIf (config.hardware.facter.reportPath != null && cfg.enable) {
-    services.xserver.videoDrivers = [ "modesetting" ];
+    services.xserver.videoDrivers = [ "amdgpu" ];
   };
 }
