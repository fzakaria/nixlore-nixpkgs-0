From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/installer: Include bcachefs in latest kernel boot option.
Date: Sun, 12 Oct 2025 21:50:07 +0000
Message-ID: <451474.patch.5189f690c7e1@nixpkgs.nixlore.dev>
In-Reply-To: <451474@nixpkgs.nixlore.dev>
References: <451474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451474/commits/5189f690c7e15d34f6b550616efea1de8210e876
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/latest-kernel.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/cd-dvd/latest-kernel.nix b/nixos/modules/installer/cd-dvd/latest-kernel.nix
index 53b9af38ba0b..20190ebd2531 100644
--- a/nixos/modules/installer/cd-dvd/latest-kernel.nix
+++ b/nixos/modules/installer/cd-dvd/latest-kernel.nix
@@ -2,6 +2,7 @@
 {
   boot.kernelPackages = pkgs.linuxPackages_latest;
   boot.supportedFilesystems.zfs = false;
+  boot.supportedFilesystems.bcachefs = true;
   environment.etc."nixos-generate-config.conf".text = ''
     [Defaults]
     Kernel=latest
