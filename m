From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix: use build packages for target helpers
Date: Sun, 05 Jul 2026 10:41:51 +0000
Message-ID: <538641.patch.6b4d16cc9d4e@nixpkgs.nixlore.dev>
In-Reply-To: <538641@nixpkgs.nixlore.dev>
References: <538641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538641/commits/6b4d16cc9d4e22b34eb15367244c1e80f5dd040b
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntp/chrony.nix      | 4 +++-
 nixos/modules/system/activation/switchable-system.nix | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 628fb09ed156..5243170d6aff 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -63,7 +63,9 @@ let
       chmod +x $out
       patchShebangs $out
     ''
-  ) { };
+   ) {
+     runCommand = pkgs.buildPackages.runCommand;
+   };
 in
 {
   options = {
diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
index 7919cc5804aa..c01a5ebcd719 100644
--- a/nixos/modules/system/activation/switchable-system.nix
+++ b/nixos/modules/system/activation/switchable-system.nix
@@ -71,7 +71,7 @@
         ln -s ${config.system.build.inhibitSwitch} $out/switch-inhibitors
       '';
 
-      build.inhibitSwitch = pkgs.writers.writeJSON "switch-inhibitors" config.system.switch.inhibitors;
+      build.inhibitSwitch = pkgs.buildPackages.writers.writeJSON "switch-inhibitors" config.system.switch.inhibitors;
 
       preSwitchChecks.switchInhibitors =
         let
