From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/plymouth: fix theme == "breeze" breakage after removing Plasma 5
Date: Fri, 29 Aug 2025 23:03:10 +0000
Message-ID: <438418.patch.7dbd50832a19@nixpkgs.nixlore.dev>
In-Reply-To: <438418@nixpkgs.nixlore.dev>
References: <438418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438418/commits/7dbd50832a197f205dcdb2cecdfe2b8f9e84ab2d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/plymouth.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 8636ec7957d2..84ff3e4af48e 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -17,6 +17,13 @@ let
   cfg = config.boot.plymouth;
   opt = options.boot.plymouth;
 
+  nixosBreezePlymouth = pkgs.kdePackages.breeze-plymouth.override {
+    logoFile = cfg.logo;
+    logoName = "nixos";
+    osName = "NixOS";
+    osVersion = config.system.nixos.release;
+  };
+
   plymouthLogos = pkgs.runCommand "plymouth-logos" { inherit (cfg) logo; } ''
     mkdir -p $out
 
@@ -80,7 +87,12 @@ in
       };
 
       themePackages = mkOption {
-        default = [ ];
+        default = lib.optional (cfg.theme == "breeze") nixosBreezePlymouth;
+        defaultText = literalMD ''
+          A NixOS branded variant of the breeze theme when
+          `config.${opt.theme} == "breeze"`, otherwise
+          `[ ]`.
+        '';
         type = types.listOf types.package;
         description = ''
           Extra theme packages for plymouth.
