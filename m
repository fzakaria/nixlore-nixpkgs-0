From: "Qyriad" <qyriad@qyriad.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer: include git in the base profile
Date: Sun, 20 Jul 2025 12:48:20 +0000
Message-ID: <426916.patch.be7105cb1c04@nixpkgs.nixlore.dev>
In-Reply-To: <426916@nixpkgs.nixlore.dev>
References: <426916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426916/commits/be7105cb1c0445a08c5fb2057b3069d05a0af662
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the minimal version of Git in the minimal NixOS installation
CD, and otherwise uses the default value of `programs.git.package`

Effectively, the GUI installer live CDs will now have pkgs.git, and the
minimal live CDs will now have pkgs.gitMinimal.

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 nixos/modules/installer/cd-dvd/installation-cd-minimal.nix | 4 +++-
 nixos/modules/profiles/base.nix                            | 3 +++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
index 8f019d3d80ac..01cd507e7a0d 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
@@ -1,7 +1,7 @@
 # This module defines a small NixOS installation CD.  It does not
 # contain any graphical stuff.
 
-{ lib, ... }:
+{ lib, pkgs, ... }:
 
 {
   imports = [
@@ -9,6 +9,8 @@
     ./installation-cd-base.nix
   ];
 
+  programs.git.package = lib.mkOverride 500 pkgs.gitMinimal;
+
   documentation.man.enable = lib.mkOverride 500 true;
 
   # Although we don't really need HTML documentation in the minimal installer,
diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index ba05c31393c0..44f30f9e6724 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -64,4 +64,7 @@
 
   # Configure host id for ZFS to work
   networking.hostId = lib.mkDefault "8425e349";
+
+  # Enable git for important commands like nixos-rebuild
+  programs.git.enable = lib.mkDefault true;
 }
