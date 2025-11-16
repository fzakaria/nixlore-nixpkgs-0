From: "vE5li" <vE5li@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] BlueMap: add `modsFolder` config setting
Date: Sun, 16 Nov 2025 00:23:51 +0000
Message-ID: <462092.patch.347d80c70c14@nixpkgs.nixlore.dev>
In-Reply-To: <462092@nixpkgs.nixlore.dev>
References: <462092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462092/commits/347d80c70c140feb6ce7e9cc10481e0fe459c416
X-GitHub-Login: vE5li
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bluemap.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/bluemap.nix b/nixos/modules/services/web-apps/bluemap.nix
index 5829b7c3e0dd..f49eabf720dd 100644
--- a/nixos/modules/services/web-apps/bluemap.nix
+++ b/nixos/modules/services/web-apps/bluemap.nix
@@ -278,6 +278,14 @@ in
         loaded in alphabetical order.
       '';
     };
+
+    modsFolder = mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        The path of the folder containing the mods that contain extra resources for rendering.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -300,7 +308,9 @@ in
         UMask = "026";
       };
       script = ''
-        ${lib.getExe pkgs.bluemap} -c ${configFolder} -gs -r
+        ${lib.getExe pkgs.bluemap} -c ${configFolder} -gs -r ${
+          lib.optionalString (cfg.modsFolder != null) "-n ${cfg.modsFolder}"
+        }
       '';
     };
 
