From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] extlinux-conf-builder: Clean up temporary files on error
Date: Sun, 01 Feb 2026 17:12:56 +0000
Message-ID: <485973.patch.dab50db24404@nixpkgs.nixlore.dev>
In-Reply-To: <485973@nixpkgs.nixlore.dev>
References: <485973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485973/commits/dab50db24404a3b74aa50a6e6e0d92b318ea4fb6
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, if an error occurs, such as running out of space on the boot
partition, temporary files are left around after the script exits.
---
 .../generic-extlinux-compatible/extlinux-conf-builder.sh      | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index 5601c30827d6..2d761a9466a5 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -63,7 +63,7 @@ copyToKernelsDir() {
     # kernels or initrd if this script is ever interrupted.
     if ! test -e $dst; then
         local dstTmp=$dst.tmp.$$
-        cp -r $src $dstTmp
+        cp -r $src $dstTmp || rm -f $dstTmp
         mv $dstTmp $dst
     fi
     filesCopied[$dst]=1
@@ -125,6 +125,8 @@ addEntry() {
 
 tmpFile="$target/extlinux/extlinux.conf.tmp.$$"
 
+trap "rm -f $tmpFile" EXIT
+
 cat > $tmpFile <<EOF
 # Generated file, all changes will be lost on nixos-rebuild!
 
