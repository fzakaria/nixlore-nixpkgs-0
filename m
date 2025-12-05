From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/plotinus: use sessionVariables for graphic settings
Date: Fri, 05 Dec 2025 19:56:24 +0000
Message-ID: <468214.patch.e7834fd7e504@nixpkgs.nixlore.dev>
In-Reply-To: <468214@nixpkgs.nixlore.dev>
References: <468214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468214/commits/e7834fd7e504637db99e01289dccad1cab8e478c
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/plotinus.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/plotinus.nix b/nixos/modules/programs/plotinus.nix
index 4867b2f963bd..6da1a3a008df 100644
--- a/nixos/modules/programs/plotinus.nix
+++ b/nixos/modules/programs/plotinus.nix
@@ -33,9 +33,11 @@ in
   ###### implementation
 
   config = lib.mkIf cfg.enable {
-    environment.sessionVariables.XDG_DATA_DIRS = [
-      "${pkgs.plotinus}/share/gsettings-schemas/${pkgs.plotinus.name}"
-    ];
-    environment.variables.GTK3_MODULES = [ "${pkgs.plotinus}/lib/libplotinus.so" ];
+    environment.sessionVariables = {
+      XDG_DATA_DIRS = [
+        "${pkgs.plotinus}/share/gsettings-schemas/${pkgs.plotinus.name}"
+      ];
+      GTK3_MODULES = [ "${pkgs.plotinus}/lib/libplotinus.so" ];
+    };
   };
 }
