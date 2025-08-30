From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/perlless: don't redundantly disable `programs.command-not-found`
Date: Sat, 30 Aug 2025 15:58:48 +0000
Message-ID: <438654.patch.f16c269a8e44@nixpkgs.nixlore.dev>
In-Reply-To: <438654@nixpkgs.nixlore.dev>
References: <438654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438654/commits/f16c269a8e44421963e95ec5df71c7bba5a4fa88
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/perlless.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
index 8df815a92443..c3737ef8a652 100644
--- a/nixos/modules/profiles/perlless.nix
+++ b/nixos/modules/profiles/perlless.nix
@@ -1,7 +1,6 @@
 { lib, pkgs, ... }:
 
 {
-
   # Remove perl from activation
   boot.initrd.systemd.enable = lib.mkDefault true;
   system.etc.overlay.enable = lib.mkDefault true;
@@ -10,7 +9,6 @@
   # Random perl remnants
   system.tools.nixos-generate-config.enable = lib.mkDefault false;
   programs.less.lessopen = lib.mkDefault null;
-  programs.command-not-found.enable = lib.mkDefault false;
   boot.loader.grub.enable = lib.mkDefault false;
   environment.defaultPackages = lib.mkDefault [ ];
   documentation.info.enable = lib.mkDefault false;
