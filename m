From: "archandanime" <36922812+archandanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-install: quote tmpdir in cleanup trap
Date: Mon, 12 Oct 2026 03:59:45 +0000
Message-ID: <573062.patch.14f66071bd6a@nixpkgs.nixlore.dev>
In-Reply-To: <573062@nixpkgs.nixlore.dev>
References: <573062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573062/commits/14f66071bd6a104dee04a1f358ad5a82cd23e7dd
X-GitHub-Login: archandanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The temporary directory path was unquoted in the EXIT trap string.
If $mountPoint contains spaces, $tmpdir expands with whitespace at
exit time, causing word splitting in `rm -rf $tmpdir`. This could
trigger accidental deletion of unintended paths.

Quote "$tmpdir" to ensure the trap safely handles paths containing
whitespace.
---
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 18e634abdcc8..01d966ccdd6d 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -238,7 +238,7 @@ fi
 
 # A place to drop temporary stuff.
 tmpdir="$(mktemp -d -p "$mountPoint")"
-trap 'rm -rf $tmpdir' EXIT
+trap 'rm -rf "$tmpdir"' EXIT
 
 # store temporary files on target filesystem by default
 export TMPDIR=${TMPDIR:-$tmpdir}
