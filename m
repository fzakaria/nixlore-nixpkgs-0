From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nspawn-container: don't enable console
Date: Fri, 16 Jan 2026 13:02:25 +0000
Message-ID: <480686.patch.2b1adfc10d90@nixpkgs.nixlore.dev>
In-Reply-To: <480686@nixpkgs.nixlore.dev>
References: <480686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480686/commits/2b1adfc10d90f90748e21eb8eeff3f6687f278f7
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Serial terminals should work regardless of vconsole settings now
---
 nixos/modules/virtualisation/nspawn-container/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
index f56167ca0b07..7f3ebf153997 100644
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -109,9 +109,6 @@ in
       }
     ];
 
-    # TODO(arianvp): Remove after https://github.com/NixOS/nixpkgs/pull/480686 is merged
-    console.enable = true;
-
     virtualisation.systemd-nspawn.options = [
       "--private-network"
       "--machine=${config.system.name}"
