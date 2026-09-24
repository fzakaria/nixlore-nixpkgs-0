From: "Josh Hoffer" <jhoffer@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow nixos-enter to work from initrd
Date: Thu, 24 Sep 2026 20:25:47 +0000
Message-ID: <566628.patch.e059a4edec01@nixpkgs.nixlore.dev>
In-Reply-To: <566628@nixpkgs.nixlore.dev>
References: <566628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566628/commits/e059a4edec011de740fc215fc1af8f6259005b9b
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-enter/nixos-enter.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
index c57a7858110a..29982e5402b2 100755
--- a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
@@ -14,7 +14,8 @@ if [ -z "$NIXOS_ENTER_REEXEC" ]; then
     fi
     exec unshare --fork --mount --uts --mount-proc $extraFlags -- "$0" "$@"
 else
-    mount --make-rprivate /
+    # Allow nixos-enter to tolerate the unsupported private-remount operation on an already-private initrd rootfs
+    mount --make-rprivate / || test "$(findmnt -n -o FSTYPE,PROPAGATION /)" = "rootfs private"
 fi
 
 mountPoint=/mnt
