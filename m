From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] nixos-grub2-theme: move to by-name
Date: Thu, 21 Aug 2025 08:34:16 +0000
Message-ID: <435514.patch.56fabd5a339a@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/56fabd5a339a94c648a2d1e4a82caa1df6f6005e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-grub2-theme/package.nix | 5 +++++
 pkgs/data/misc/nixos-artwork/grub2-theme.nix  | 5 -----
 pkgs/top-level/all-packages.nix               | 1 -
 3 files changed, 5 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-grub2-theme/package.nix
 delete mode 100644 pkgs/data/misc/nixos-artwork/grub2-theme.nix

diff --git a/pkgs/by-name/ni/nixos-grub2-theme/package.nix b/pkgs/by-name/ni/nixos-grub2-theme/package.nix
new file mode 100644
index 000000000000..57f53c5d5980
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-grub2-theme/package.nix
@@ -0,0 +1,5 @@
+{ fetchzip }:
+fetchzip {
+  url = "https://github.com/NixOS/nixos-artwork/releases/download/bootloader-18.09-pre/grub2-installer.tar.bz2";
+  sha256 = "0rhh061m1hpgadm7587inw3fxfacnd53xjc53w3vzghlck56djq5";
+}
diff --git a/pkgs/data/misc/nixos-artwork/grub2-theme.nix b/pkgs/data/misc/nixos-artwork/grub2-theme.nix
deleted file mode 100644
index 57f53c5d5980..000000000000
--- a/pkgs/data/misc/nixos-artwork/grub2-theme.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ fetchzip }:
-fetchzip {
-  url = "https://github.com/NixOS/nixos-artwork/releases/download/bootloader-18.09-pre/grub2-installer.tar.bz2";
-  sha256 = "0rhh061m1hpgadm7587inw3fxfacnd53xjc53w3vzghlck56djq5";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fe0bbffe8dd..6e4df9fee27b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15634,7 +15634,6 @@ with pkgs;
 
   nixos-artwork = callPackage ../data/misc/nixos-artwork { };
   nixos-icons = callPackage ../data/misc/nixos-artwork/icons.nix { };
-  nixos-grub2-theme = callPackage ../data/misc/nixos-artwork/grub2-theme.nix { };
 
   nixos-rebuild = callPackage ../os-specific/linux/nixos-rebuild { };
 
