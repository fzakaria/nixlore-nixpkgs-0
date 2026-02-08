From: "Cameron Smith" <cameron.ray.smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nix-required-mounts: nvidia-gpu preset requires hardware.graphics
Date: Sun, 08 Feb 2026 03:58:02 +0000
Message-ID: <488199.patch.867b4878b711@nixpkgs.nixlore.dev>
In-Reply-To: <488199@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199/commits/867b4878b711adce951ee21e5e0bdc30039d6e80
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nix-required-mounts.nix    | 1 +
 pkgs/by-name/ni/nix-required-mounts/eval-test.nix | 7 +++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
index df00047f6565..962116c97575 100644
--- a/nixos/modules/programs/nix-required-mounts.nix
+++ b/nixos/modules/programs/nix-required-mounts.nix
@@ -111,6 +111,7 @@ in
     lib.mkMerge [
       { nix.settings.pre-build-hook = lib.getExe cfg.package; }
       (lib.mkIf cfg.presets.nvidia-gpu.enable {
+        hardware.graphics.enable = lib.mkDefault true;
         nix.settings.system-features = cfg.allowedPatterns.nvidia-gpu.onFeatures;
         programs.nix-required-mounts.allowedPatterns = {
           inherit (defaults) nvidia-gpu;
diff --git a/pkgs/by-name/ni/nix-required-mounts/eval-test.nix b/pkgs/by-name/ni/nix-required-mounts/eval-test.nix
index ba7fc1234033..81f1a4f8ca84 100644
--- a/pkgs/by-name/ni/nix-required-mounts/eval-test.nix
+++ b/pkgs/by-name/ni/nix-required-mounts/eval-test.nix
@@ -4,9 +4,8 @@
   runCommand,
 }:
 let
-  machine = nixos {
+  base = nixos {
     services.userborn.enable = true;
-    hardware.graphics.enable = true;
     programs.nix-required-mounts = {
       enable = true;
       presets.nvidia-gpu.enable = true;
@@ -15,8 +14,12 @@ let
     boot.loader.grub.enable = false;
     system.stateVersion = lib.trivial.release;
   };
+  machine = base.extendModules {
+    modules = [ { hardware.graphics.enable = true; } ];
+  };
 in
 runCommand "nix-required-mounts-eval-nvidia-gpu-preset" { } ''
+  echo "Successfully evaluated ${base.config.system.build.toplevel}"
   echo "Successfully evaluated ${machine.config.system.build.toplevel}"
   echo "This means that combining nix-required-mounts with userborn no longer causes infinite recursion (#488199)"
   touch $out
