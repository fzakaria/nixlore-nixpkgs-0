From: "Faeiz Mahrus" <faeizmahrus@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/fontconfig: include config.fonts.packages in confPackages
Date: Sat, 24 Oct 2026 19:25:53 +0000
Message-ID: <578451.patch.e77369f4920c@nixpkgs.nixlore.dev>
In-Reply-To: <578451@nixpkgs.nixlore.dev>
References: <578451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578451/commits/e77369f4920c06046899d2ffdbe8fa3280cb141f
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity
---
 nixos/modules/config/fonts/fontconfig.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 16b22841ac14..f3a05b67528e 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -668,7 +668,7 @@ in
       '';
     })
     (lib.mkIf cfg.enable {
-      fonts.fontconfig.confPackages = [ confPkg ];
+      fonts.fontconfig.confPackages = [ confPkg ] ++ config.fonts.packages;
     })
   ];
 
