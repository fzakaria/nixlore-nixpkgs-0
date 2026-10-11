From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/93] linux: use `stripDebugList` to strip `$out/vmlinux`
Date: Sun, 11 Oct 2026 14:00:27 +0000
Message-ID: <572819.patch.b47137a06229@nixpkgs.nixlore.dev>
In-Reply-To: <572819@nixpkgs.nixlore.dev>
References: <572819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572819/commits/b47137a0622978d0e301cbf2d7d37897a323dbd0
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only relevant when the `vmlinux` ELF target is used.

As before, we don’t strip the `vmlinux` in the `dev` output (which
makes it extremely huge and makes the stripping of the source tree
we do quite pointless, but that’s a matter for another day…),
as that’s a symlink since the previous commit.
---
 pkgs/os-specific/linux/kernel/build.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index f9dd194fdf59..76c502277b04 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -502,11 +502,13 @@ lib.makeOverridable (
       find -empty -type d -delete
     '';
 
-    preFixup = ''
-      if [ -z "''${dontStrip-}" -a -e $out/vmlinux ]; then
-        $STRIP -v -S -p $out/vmlinux
-      fi
-    '';
+    stripDebugList = [
+      "lib"
+
+      # Only relevant for `$out/vmlinux` when that target is used; this
+      # doesn’t strip `$dev/vmlinux`, as it’s a symbolic link.
+      "vmlinux"
+    ];
 
     stripExclude = [ "lib/modules/${modDirVersion}/build/vmlinux" ];
 
