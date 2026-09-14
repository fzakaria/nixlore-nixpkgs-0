From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus/virtual-machine: explicitly enable repart image
Date: Mon, 14 Sep 2026 13:33:28 +0000
Message-ID: <563209.patch.fed772ea5f79@nixpkgs.nixlore.dev>
In-Reply-To: <563209@nixpkgs.nixlore.dev>
References: <563209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563209/commits/fed772ea5f79fd39bc234e9289efffe54592f762
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes hydra eval error
---
 nixos/modules/virtualisation/incus-virtual-machine.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/incus-virtual-machine.nix b/nixos/modules/virtualisation/incus-virtual-machine.nix
index a5f244a44176..9ef00f5d2c17 100644
--- a/nixos/modules/virtualisation/incus-virtual-machine.nix
+++ b/nixos/modules/virtualisation/incus-virtual-machine.nix
@@ -47,6 +47,7 @@ in
     });
 
     image.repart = {
+      enable = true;
       name = "nixos";
       version = null;
       sectorSize = 512;
