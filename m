From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/google-compute-image: forward configFile instead of falling back
Date: Tue, 23 Jun 2026 16:13:13 +0000
Message-ID: <534637.patch.d5000091f28d@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637/commits/d5000091f28d484ddbc4aace50b9f46675063f48
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/google-compute-image.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index 7b43b7d72350..fc99e64bb804 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -107,7 +107,10 @@ in
       fsType = "vfat";
     };
 
-    virtualisation.configFile = lib.mkDefault defaultConfigFile;
+    virtualisation.configFile = lib.mkMerge [
+      (lib.mkDefault defaultConfigFile)
+      (lib.mkIf (cfg.configFile != null) cfg.configFile)
+    ];
 
     system.nixos.tags = [ "google-compute" ];
     image.extension = "raw.tar.gz";
@@ -134,10 +137,9 @@ in
         popd
       '';
       format = "raw";
-      configFile = if cfg.configFile == null then config.virtualisation.configFile else cfg.configFile;
       inherit (cfg) contents;
       partitionTableType = if cfg.efi then "efi" else "legacy";
-      inherit (config.virtualisation) diskSize;
+      inherit (config.virtualisation) configFile diskSize;
       memSize = cfg.buildMemSize;
       inherit config lib pkgs;
     };
