From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gamescope: refactor option `capSysNice` using `lib.mkEnableOption`
Date: Sat, 23 May 2026 16:06:49 +0000
Message-ID: <523400.patch.22cd0278eeac@nixpkgs.nixlore.dev>
In-Reply-To: <523400@nixpkgs.nixlore.dev>
References: <523400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523400/commits/22cd0278eeacacdacfd429ad6dac33259b165d18
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gamescope.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/programs/gamescope.nix b/nixos/modules/programs/gamescope.nix
index d83486e5054f..6939ae43201f 100644
--- a/nixos/modules/programs/gamescope.nix
+++ b/nixos/modules/programs/gamescope.nix
@@ -28,14 +28,7 @@ in
 
     enableWsi = lib.mkEnableOption "gamescope-wsi, the Vulkan WSI layer, alongside gamescope";
 
-    capSysNice = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        Add cap_sys_nice capability to the GameScope
-        binary so that it may renice itself.
-      '';
-    };
+    capSysNice = lib.mkEnableOption "the cap_sys_nice capability on the GameScope binary so that it may renice itself";
 
     args = lib.mkOption {
       type = lib.types.listOf lib.types.str;
