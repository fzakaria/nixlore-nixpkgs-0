From: "Ratakor" <ratakor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pmount: Fix LUKS integration
Date: Fri, 15 Aug 2025 00:10:37 +0000
Message-ID: <433847.patch.8f6f920b57d2@nixpkgs.nixlore.dev>
In-Reply-To: <433847@nixpkgs.nixlore.dev>
References: <433847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433847/commits/8f6f920b57d2de48cbdc39b8c588464d608906ff
X-GitHub-Login: Ratakor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmount/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pm/pmount/package.nix b/pkgs/by-name/pm/pmount/package.nix
index 1521fedf4237..b1b56d4a6a7f 100644
--- a/pkgs/by-name/pm/pmount/package.nix
+++ b/pkgs/by-name/pm/pmount/package.nix
@@ -6,6 +6,7 @@
   intltool,
   ntfs3g,
   util-linux,
+  cryptsetup,
   mediaDir ? "/media/",
   lockDir ? "/var/lock/pmount",
   whiteList ? "/etc/pmount.allow",
@@ -65,6 +66,7 @@ stdenv.mkDerivation rec {
     "--with-mount-prog=${util-linux}/bin/mount"
     "--with-umount-prog=${util-linux}/bin/umount"
     "--with-mount-ntfs3g=${ntfs3g}/sbin/mount.ntfs-3g"
+    "--with-cryptsetup-prog=${cryptsetup}/bin/cryptsetup"
   ];
 
   postConfigure = ''
