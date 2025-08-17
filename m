From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bcachefs: remove linuxPackages_latest requirement
Date: Sun, 17 Aug 2025 13:01:27 +0000
Message-ID: <434476.patch.e0fe5e3f3a54@nixpkgs.nixlore.dev>
In-Reply-To: <434476@nixpkgs.nixlore.dev>
References: <434476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434476/commits/e0fe5e3f3a542e414f27761fb72467d844309eab
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs has been on 6.12 for a while
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index bc5737bb8e39..9f0046d49d9c 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -228,8 +228,6 @@ in
         inherit assertions;
         # needed for systemd-remount-fs
         system.fsPackages = [ pkgs.bcachefs-tools ];
-        # FIXME: Remove this line when the LTS (default) kernel is at least version 6.7
-        boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
         services.udev.packages = [ pkgs.bcachefs-tools ];
 
         systemd = {
