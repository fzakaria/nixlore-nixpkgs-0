From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/installer: move some settings from cd-base to installation-device profile
Date: Fri, 28 Nov 2025 00:50:05 +0000
Message-ID: <465786.patch.753a4b0230c4@nixpkgs.nixlore.dev>
In-Reply-To: <465786@nixpkgs.nixlore.dev>
References: <465786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465786/commits/753a4b0230c43e0dd1678425f619ee3163fda8a3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a better place for the packages
(cf. https://github.com/NixOS/nixpkgs/pull/426916#pullrequestreview-3036087813),
and this prevents warnings about unset stateVersion for sd card installers.
---
 .../installer/cd-dvd/installation-cd-base.nix       |  8 --------
 nixos/modules/profiles/installation-device.nix      | 13 ++++++++++++-
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
index 48aabadb16a8..8290f0740cf2 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
@@ -46,12 +46,4 @@
       esac
     done
   '';
-
-  environment.defaultPackages = with pkgs; [
-    rsync
-  ];
-
-  programs.git.enable = lib.mkDefault true;
-
-  system.stateVersion = lib.mkDefault lib.trivial.release;
 }
diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 3865613da23c..658b1cc41a82 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -133,7 +133,18 @@ with lib;
     # allow nix-copy to live system
     nix.settings.trusted-users = [ "nixos" ];
 
-    # Install less voices for speechd to save some space
+    # Provide rsync by default
+    environment.defaultPackages = with pkgs; [
+      rsync
+    ];
+
+    # Provide git by default
+    programs.git.enable = lib.mkDefault true;
+
+    # Set a default stateVersion to prevent evaluation warnings
+    system.stateVersion = lib.mkDefault lib.trivial.release;
+
+    # Install fewer voices for speechd to save some space
     nixpkgs.overlays = [
       (_: prev: {
         mbrola-voices = prev.mbrola-voices.override {
