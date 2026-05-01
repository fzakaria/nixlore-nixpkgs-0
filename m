From: =?utf-8?q?L=C6=B0=C6=A1ng_Vi=E1=BB=87t_Ho=C3=A0ng?= <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/etc-overlay: replace `pkgs.move-mount-beneath` with `mount`
Date: Fri, 01 May 2026 05:27:38 +0000
Message-ID: <515304.patch.35fb2e4ac065@nixpkgs.nixlore.dev>
In-Reply-To: <515304@nixpkgs.nixlore.dev>
References: <515304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515304/commits/35fb2e4ac065ed124e51144eb29d5eabd3c1425c
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of util-linux v2.42, we can use `mount` to move mounts beneath.
---
 nixos/modules/system/etc/etc.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 65d3a5192c45..dcd2f7fccca7 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -330,11 +330,7 @@ in
               done
 
               # Move the new temporary /etc mount underneath the current /etc mount.
-              #
-              # This should eventually use util-linux to perform this move beneath,
-              # however, this functionality is not yet in util-linux. See this
-              # tracking issue: https://github.com/util-linux/util-linux/issues/2604
-              ${pkgs.move-mount-beneath}/bin/move-mount --move --beneath "$tmpEtcMount" /etc
+              mount --move --beneath "$tmpEtcMount" /etc
 
               # Unmount the top /etc mount to atomically reveal the new mount.
               umount --lazy --recursive /etc
