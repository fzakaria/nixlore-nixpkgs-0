From: "Gabriella Gonzalez" <gabriel@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/55] nixos-install: Disable min-free
Date: Tue, 22 Jul 2025 00:26:15 +0000
Message-ID: <427277.patch.57da0b06245c@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/57da0b06245ceb53d4ba43926ef14980f44221e1
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://awakesecurity.atlassian.net/browse/MONAPP-27168

`make-disk-image` was hanging in the middle of the `nixos-install`
step:

https://github.com/NixOS/nixpkgs/blob/41c440bebe969c5fc70c97f6b95536b33d50b152/nixos/lib/make-disk-image.nix#L279-L282

… specifically the `nix-env` sub-step:

https://github.com/NixOS/nixpkgs/blob/e6f82bab843bd083cc7b46448a3a73809791713f/nixos/modules/installer/tools/nixos-install.sh#L165-L167

… if an auto-GC was triggered via the min-free option in the middle
of that step.  The fix is to disable `min-free` during a `nixos-install`
to prevent this from happening.
---
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 2a592223a921..6c7906ebfead 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -106,6 +106,8 @@ while [ "$#" -gt 0 ]; do
     esac
 done
 
+extraBuildFlags+=('--option' 'min-free' '0')
+
 if ! test -e "$mountPoint"; then
     echo "mount point $mountPoint doesn't exist"
     exit 1
