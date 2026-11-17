From: "ncaq" <ncaq@ncaq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapper: fix path of btrfs program
Date: Tue, 17 Nov 2026 10:37:34 +0000
Message-ID: <589454.patch.f4473ac290e9@nixpkgs.nixlore.dev>
In-Reply-To: <589454@nixpkgs.nixlore.dev>
References: <589454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589454/commits/f4473ac290e9a346f62399b2afaff63774ae423b
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure.ac looks up the btrfs program in PATH.
It falls back to `/usr/sbin/btrfs` when btrfs is not found.
With `strictDeps = true` and btrfs-progs only in `buildInputs`,
btrfs is not in PATH at configure time.
So the fallback `/usr/sbin/btrfs` was compiled in.

snbk and systemd-helper execute `BTRFS_BIN`.
On NixOS that path does not exist.
So `snbk transfer` and snapper-backup.service always failed.

Pass `BTRFS_BIN` explicitly in the same way as `DIFFBIN` and `RMBIN`.

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/sn/snapper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sn/snapper/package.nix b/pkgs/by-name/sn/snapper/package.nix
index 34777bb613ea..15e22b60f550 100644
--- a/pkgs/by-name/sn/snapper/package.nix
+++ b/pkgs/by-name/sn/snapper/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--disable-ext4" # requires patched kernel & e2fsprogs
+    "BTRFS_BIN=${btrfs-progs}/bin/btrfs"
     "DIFFBIN=${diffutils}/bin/diff"
     "RMBIN=${coreutils}/bin/rm"
   ];
