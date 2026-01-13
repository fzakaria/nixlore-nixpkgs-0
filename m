From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/installation-cd-graphical-calamares-plasma6: use plasma-login-manager and plasma-keyboard
Date: Tue, 13 Jan 2026 19:55:41 +0000
Message-ID: <479797.patch.ff1108167784@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797/commits/ff1108167784fb01a5f0ac2591ffc8d3d2bd262c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cd-dvd/installation-cd-graphical-calamares-plasma6.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
index 793f0cabc996..250c4ed73d87 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
@@ -11,7 +11,7 @@
 
   # Automatically login as nixos.
   services.displayManager = {
-    sddm.enable = true;
+    plasma-login-manager.enable = true;
     autoLogin = {
       enable = true;
       user = "nixos";
@@ -19,9 +19,8 @@
   };
 
   environment.systemPackages = [
-    # FIXME: using Qt5 builds of Maliit as upstream has not ported to Qt6 yet
-    pkgs.maliit-framework
-    pkgs.maliit-keyboard
+    # provide onscreen keyboard
+    pkgs.kdePackages.plasma-keyboard
   ];
 
   environment.plasma6.excludePackages = [
