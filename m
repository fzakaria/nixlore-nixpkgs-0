From: "lolbinarycat" <dogedoge61+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] swhkd: Apply suggestions from code review
Date: Tue, 23 Apr 2024 02:35:11 +0000
Message-ID: <306159.patch.de952769e4e0@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159/commits/de952769e4e07b0309cb2e60b0be18c8b9aed4df
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/wayland/swhkd.nix | 14 ++++--------
 pkgs/by-name/sw/swhkd/package.nix        | 28 +++++++++++++-----------
 2 files changed, 19 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/wayland/swhkd.nix b/nixos/modules/services/wayland/swhkd.nix
index 87ed8f309426..632769504485 100644
--- a/nixos/modules/services/wayland/swhkd.nix
+++ b/nixos/modules/services/wayland/swhkd.nix
@@ -5,23 +5,17 @@ let
   cfg = config.services.swhkd;
 in {
   options.services.swhkd = {
-    enable = mkEnableOption (lib.mdDoc "simple wayland hotkey daemon");
+    enable = mkEnableOption "simple wayland hotkey daemon";
     package = mkPackageOption pkgs "swhkd" {};
-    installManpages = mkOption {
-      type = lib.types.bool;
-      default = true;
-      description = "install swhkd manual pages";
-    };
     swhkdrc = mkOption {
-      type = lib.types.str;
+      type = lib.types.lines;
       default = "";
-      description = "contents of the system-wide swhkdrc file";
+      description = "contents of the system-wide swhkdrc file. See {manpage}`swhkd(5) for more details on the config format.";
     };
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages =
-      [ cfg.package.bin cfg.package.out ] ++ optional cfg.installManpages cfg.package.man;
+    environment.systemPackages = [ cfg.package ];
     environment.etc."swhkd/swhkdrc".text = cfg.swhkdrc;
     security.polkit.enable = true;
   };
diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
index 58146fb1096b..b7275c2c33ec 100644
--- a/pkgs/by-name/sw/swhkd/package.nix
+++ b/pkgs/by-name/sw/swhkd/package.nix
@@ -16,12 +16,12 @@ rustPlatform.buildRustPackage rec {
     outputs = [ "bin" "man" "out" ];
 
     src = fetchFromGitHub {
-        owner = "waycrate";
-        repo = "swhkd";
-        # build from master, since the 1.2.1 makefile is unsutible for packaging
-        rev = "f8519a54900d72492a6c036b32e472c108d44dbf";
-        hash = "sha256-zyGyZOG8gAtsRkzSRH1M777fPv1wudbVsBrSTJ5CBnY=";
-      };
+      owner = "waycrate";
+      repo = "swhkd";
+      # build from master, since the 1.2.1 makefile is unsutible for packaging
+      rev = "f8519a54900d72492a6c036b32e472c108d44dbf";
+      hash = "sha256-zyGyZOG8gAtsRkzSRH1M777fPv1wudbVsBrSTJ5CBnY=";
+    };
 
     nativeBuildInputs = [
       scdoc
@@ -30,7 +30,9 @@ rustPlatform.buildRustPackage rec {
 
     # the makefile tries to set the ownership of a file to root.
     # this will fail, but files are owned by root anyways.
-    postPatch = "sed -ie 's/-o root//' Makefile";
+    postPatch = ''
+      sed -ie 's/-o root//' Makefile
+    '';
 
     buildPhase = ''
       runHook preBuild
@@ -59,10 +61,10 @@ rustPlatform.buildRustPackage rec {
     ];
 
     meta = with lib; {
-        description = "A drop-in replacement for sxhkd that works with wayland";
-        homepage = "https://github.com/waycrate/swhkd";
-        changelog = "https://github.com/waycrate/swhkd/blob/${src.rev}/CHANGELOG.md";
-        license = licenses.bsd2;
-        maintainers = with maintainers; [ binarycat ];
-      };
+      description = "A drop-in replacement for sxhkd that works with wayland";
+      homepage = "https://github.com/waycrate/swhkd";
+      changelog = "https://github.com/waycrate/swhkd/blob/${src.rev}/CHANGELOG.md";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ binarycat ];
+    };
   }
