From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/top-level: mark toplevel.meta.packageType as operating-system
Date: Fri, 07 Nov 2025 19:17:18 +0000
Message-ID: <459543.patch.546da466ee79@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543/commits/546da466ee798ac1b731fa54d1c3f3174dffddd7
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index f09bd38aa393..effb90a54d21 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -73,6 +73,8 @@ let
       nixosLabel = config.system.nixos.label;
 
       inherit (config.system) extraDependencies;
+
+      meta.packageType = [ lib.packageTypes.operating-system ];
     }
     // config.system.systemBuilderArgs
   );
