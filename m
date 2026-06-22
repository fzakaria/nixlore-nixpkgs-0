From: "fsnkty" <fsnkty@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/plasma6: add excludeRequiredPackages option
Date: Mon, 22 Jun 2026 04:17:21 +0000
Message-ID: <534124.patch.e1cc444f0968@nixpkgs.nixlore.dev>
In-Reply-To: <534124@nixpkgs.nixlore.dev>
References: <534124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534124/commits/e1cc444f096811bbff87916233c9f39e7ba8ba34
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktop-managers/plasma6.nix     | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 6bcd7f0a2507..41315733ad07 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -103,11 +103,26 @@ in
       };
     };
 
-    environment.plasma6.excludePackages = mkOption {
-      description = "List of default packages to exclude from the configuration";
-      type = types.listOf types.package;
-      default = [ ];
-      example = literalExpression "[ pkgs.kdePackages.elisa ]";
+    environment.plasma6 = {
+      excludePackages = mkOption {
+        description = "List of default packages to exclude from the configuration";
+        type = types.listOf types.package;
+        default = [ ];
+        example = literalExpression "[ pkgs.kdePackages.elisa ]";
+      };
+      # FIXME: warn the user effectively about the potential danger of this option
+      excludeRequiredPackages = mkOption {
+        description = ''
+          WARNING: although some packages here can be safely removed, many will make the desktop fundamentally unuseable if removed
+          and or quitely and subtley break many different features. ensure you understand what you are excluding.
+          removal of many of these packages after having previously included them may make for invalid user config and or state which could both quitely break features or outright break the desktop.
+
+          List of required packages to exclude from the configuration.
+        '';
+        type = types.listOf types.package;
+        default = [ ];
+        example = literalExpression "[ pkgs.kdePackages.kde-inotify-survey ]";
+      };
     };
   };
 
@@ -244,7 +259,7 @@ in
               kdePackages.discover
             ];
         in
-        requiredPackages
+        utils.removePackagesByName requiredPackages config.environment.plasma6.excludeRequiredPackages
         ++ utils.removePackagesByName optionalPackages config.environment.plasma6.excludePackages
         ++ optionals config.services.desktopManager.plasma6.enableQt5Integration [
           kdePackages.breeze.qt5
