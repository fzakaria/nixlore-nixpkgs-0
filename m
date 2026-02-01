From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/images: add repart-appliance image-variant
Date: Sun, 01 Feb 2026 14:46:15 +0000
Message-ID: <485950.patch.b690dd1f8d17@nixpkgs.nixlore.dev>
In-Reply-To: <485950@nixpkgs.nixlore.dev>
References: <485950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485950/commits/b690dd1f8d17d254e9aef23afca6b3c30313974a
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows building appliance images with
nixos-rebuild build-image --image-variant repart-appliance
---
 nixos/modules/image/images.nix           |  1 +
 nixos/modules/image/repart-appliance.nix | 10 ++++++++++
 2 files changed, 11 insertions(+)
 create mode 100644 nixos/modules/image/repart-appliance.nix

diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
index b8729e6e3e6a..960275359057 100644
--- a/nixos/modules/image/images.nix
+++ b/nixos/modules/image/images.nix
@@ -9,6 +9,7 @@ let
   inherit (lib) types;
 
   imageModules = {
+    repart = ./repart.nix;
     amazon = ../../maintainers/scripts/ec2/amazon-image.nix;
     azure = ../virtualisation/azure-image.nix;
     cloudstack = ../../maintainers/scripts/cloudstack/cloudstack-image.nix;
diff --git a/nixos/modules/image/repart-appliance.nix b/nixos/modules/image/repart-appliance.nix
new file mode 100644
index 000000000000..e77e9574384c
--- /dev/null
+++ b/nixos/modules/image/repart-appliance.nix
@@ -0,0 +1,10 @@
+{ modulesPath, ... }:
+{
+  imports = map (module: "${modulesPath}/${module}") [
+    "image/repart.nix"
+    "profiles/image-based-appliance.nix"
+    "profiles/bashless.nix"
+  ];
+
+  boot.initrd.systemd.root = "gpt-auto";
+}
