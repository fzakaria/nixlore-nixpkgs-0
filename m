From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/top-level: mark toplevel.meta.type as operating-system
Date: Sat, 08 Nov 2025 15:15:28 +0000
Message-ID: <459780.patch.767cd9d97820@nixpkgs.nixlore.dev>
In-Reply-To: <459780@nixpkgs.nixlore.dev>
References: <459780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459780/commits/767cd9d97820249e5db2d3c0c7ef350132c4afc3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 9a1cde27bf77..2805883ab2ef 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -75,6 +75,8 @@ let
       nixosLabel = config.system.nixos.label;
 
       inherit (config.system) extraDependencies;
+
+      meta.type = [ lib.packageTypes.operating-system ];
     }
     // config.system.systemBuilderArgs
   );
