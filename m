From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n/input-method: cleanup immodules.cache
Date: Thu, 28 Aug 2025 00:32:50 +0000
Message-ID: <437725.patch.044da2ce980b@nixpkgs.nixlore.dev>
In-Reply-To: <437725@nixpkgs.nixlore.dev>
References: <437725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437725/commits/044da2ce980b238dd201921acf66b255e1b50fca
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
index a7f1b0b01d80..2842a45bd857 100644
--- a/nixos/modules/i18n/input-method/default.nix
+++ b/nixos/modules/i18n/input-method/default.nix
@@ -28,6 +28,7 @@ let
       ''
         mkdir -p $out/etc/gtk-2.0/
         GTK_PATH=${cfg.package}/lib/gtk-2.0/ ${pkgs.stdenv.hostPlatform.emulator pkgs.buildPackages} ${lib.getExe' pkgs.gtk2.dev "gtk-query-immodules-2.0"} > $out/etc/gtk-2.0/immodules.cache
+        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i $out/etc/gtk-2.0/immodules.cache
       '';
 
   gtk3_cache =
@@ -42,6 +43,7 @@ let
       ''
         mkdir -p $out/etc/gtk-3.0/
         GTK_PATH=${cfg.package}/lib/gtk-3.0/ ${pkgs.stdenv.hostPlatform.emulator pkgs.buildPackages} ${lib.getExe' pkgs.gtk3.dev "gtk-query-immodules-3.0"} > $out/etc/gtk-3.0/immodules.cache
+        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i $out/etc/gtk-3.0/immodules.cache
       '';
 
 in
