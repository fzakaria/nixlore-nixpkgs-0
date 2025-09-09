From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kmscon: fix option descriptions
Date: Tue, 09 Sep 2025 13:43:49 +0000
Message-ID: <441468.patch.cc651f49de97@nixpkgs.nixlore.dev>
In-Reply-To: <441468@nixpkgs.nixlore.dev>
References: <441468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441468/commits/cc651f49de97a2b342228886561210a9df1bc8b0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/kmscon.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index dbc41aa53523..70d3e15e6e36 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -33,12 +33,12 @@ in
         kmscon is a kms/dri-based userspace virtual terminal implementation.
         It supports a richer feature set than the standard linux console VT,
         including full unicode support, and when the video card supports drm
-        should be much faster.
+        should be much faster
       '';
 
       package = mkPackageOption pkgs "kmscon" { };
 
-      hwRender = mkEnableOption "3D hardware acceleration to render the console.";
+      hwRender = mkEnableOption "3D hardware acceleration to render the console";
 
       fonts = mkOption {
         description = "Fonts used by kmscon, in order of priority.";
@@ -63,7 +63,9 @@ in
           nullOr (nonEmptyListOf fontType);
       };
 
-      useXkbConfig = mkEnableOption "configure keymap from xserver keyboard settings.";
+      useXkbConfig = mkEnableOption "" // {
+        description = "Whether to configure keymap from xserver keyboard settings.";
+      };
 
       extraConfig = mkOption {
         description = "Extra contents of the kmscon.conf file.";
