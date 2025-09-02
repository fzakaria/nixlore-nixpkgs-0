From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/lxqt: add option: extraPackages
Date: Tue, 02 Sep 2025 12:48:04 +0000
Message-ID: <439536.patch.873fabf26a59@nixpkgs.nixlore.dev>
In-Reply-To: <439536@nixpkgs.nixlore.dev>
References: <439536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439536/commits/873fabf26a59612cbf1c43854fa520342370c9bc
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/lxqt.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index 6bd6da834b65..1ccaa28f8642 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -28,6 +28,14 @@ in
         description = "The package that provides a default icon theme.";
       };
 
+    services.xserver.desktopManager.lxqt.extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
+      default = [ ];
+      defaultText = lib.literalExpression "[ ]";
+      example = lib.literalExpression "with pkgs; [ xscreensaver ]";
+      description = "Extra packages to be installed system wide.";
+    };
+
     environment.lxqt.excludePackages = mkOption {
       type = with lib.types; listOf package;
       default = [ ];
@@ -64,7 +72,8 @@ in
       pkgs.lxqt.preRequisitePackages
       ++ pkgs.lxqt.corePackages
       ++ [ cfg.iconThemePackage ]
-      ++ (utils.removePackagesByName pkgs.lxqt.optionalPackages config.environment.lxqt.excludePackages);
+      ++ (utils.removePackagesByName pkgs.lxqt.optionalPackages config.environment.lxqt.excludePackages)
+      ++ cfg.extraPackages;
 
     # Link some extra directories in /run/current-system/software/share
     environment.pathsToLink = [ "/share" ];
