From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freebsd: bootstrap files built with patchelf 0.19.2 hold a find, sed, tar, and xargs that FreeBSD cannot execute
Date: Sun, 08 Nov 2026 23:41:06 +0000
Message-ID: <584846.c6728802687@nixpkgs.nixlore.dev>
In-Reply-To: <584846@nixpkgs.nixlore.dev>
References: <584846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584846#issuecomment-6728802687
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the issue, and I no longer think this was triaged correctly. As far as I can tell, the files uploaded as per 315354ea3f141e798ba486e627a0dc7c56cadcf4 seem to already have this fixed. I don't have a VM with enough disk space on it to actually test the full stdenv build (ping @artemist) but I am in fact able to run `find` and `grep` out of the tarball whose hashes are pinned on the nixpkgs master branch:

https://github.com/user-attachments/assets/95507416-33c4-46b9-9b8c-3182a13f198d

Furthermore, the diff between the `grep` binaries program headers between that tarball and the one produced by building off the current nixpkgs master is minimal, while the diff between that one and the previous version look a lot like fixing the issue you describe.
```shell
[+] ~/proj/nix/nixpkgs% showfile() { tar -xJ -O $1 | (TMPFILE=$(mktemp); cat >$TMPFILE; readelf --program-headers $TMPFILE; rm -f $TMPFILE); }

[+] ~/proj/nix/nixpkgs% diff -u --color <(curl -s --follow http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d/bootstrap-tools.tar.xz | showfile ./bin/grep) <(cat $(nix-build pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix -A bootstrapTools) | showfile ./bin/grep)
--- /proc/self/fd/11	2026-11-08 15:41:21.012784534 -0700
+++ /proc/self/fd/12	2026-11-08 15:41:21.012784534 -0700
@@ -10,7 +10,7 @@
                  0x0000000000000268 0x0000000000000268  R      0x8
   INTERP         0x00000000000002a8 0x00000000002002a8 0x00000000002002a8
                  0x000000000000004c 0x000000000000004c  R      0x1
-      [Requesting program interpreter: /nix/store/74p25ds2gfczhjbc37agcr0012rg2m1d-libc-15.0.0/libexec/ld-elf.so.1]
+      [Requesting program interpreter: /nix/store/skpbfm6xrw9ixwz3c672kwl6ydr4j1da-libc-15.0.0/libexec/ld-elf.so.1]
   LOAD           0x0000000000000000 0x0000000000200000 0x0000000000200000
                  0x000000000000cdb4 0x000000000000cdb4  R      0x1000
   LOAD           0x000000000000cdc0 0x000000000020ddc0 0x000000000020ddc0

[+] ~/proj/nix/nixpkgs% diff -u --color <(curl -s --follow http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/87c888eedeced2c577b21a86b5bce79b3067ab20/bootstrap-tools.tar.xz | showfile ./bin/grep) <(curl -s --follow http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d/bootstrap-tools.tar.xz | showfile ./bin/grep)
--- /proc/self/fd/11	2026-11-08 15:42:09.656385088 -0700
+++ /proc/self/fd/12	2026-11-08 15:42:09.656385088 -0700
@@ -1,6 +1,6 @@
 
 Elf file type is EXEC (Executable file)
-Entry point 0x20dd90
+Entry point 0x20ddc0
 There are 11 program headers, starting at offset 64
 
 Program Headers:
@@ -10,20 +10,20 @@
                  0x0000000000000268 0x0000000000000268  R      0x8
   INTERP         0x00000000000002a8 0x00000000002002a8 0x00000000002002a8
                  0x000000000000004c 0x000000000000004c  R      0x1
-      [Requesting program interpreter: /nix/store/37aqyy0fi3gizz8k02nx5vld4wsqkhrk-libc-15.0.0/libexec/ld-elf.so.1]
+      [Requesting program interpreter: /nix/store/74p25ds2gfczhjbc37agcr0012rg2m1d-libc-15.0.0/libexec/ld-elf.so.1]
   LOAD           0x0000000000000000 0x0000000000200000 0x0000000000200000
-                 0x000000000000cd84 0x000000000000cd84  R      0x1000
-  LOAD           0x000000000000cd90 0x000000000020dd90 0x000000000020dd90
+                 0x000000000000cdb4 0x000000000000cdb4  R      0x1000
+  LOAD           0x000000000000cdc0 0x000000000020ddc0 0x000000000020ddc0
                  0x00000000000360f0 0x00000000000360f0  R E    0x1000
-  LOAD           0x0000000000042e80 0x0000000000244e80 0x0000000000244e80
-                 0x0000000000001000 0x0000000000001180  RW     0x1000
-  LOAD           0x0000000000043e80 0x0000000000246e80 0x0000000000246e80
+  LOAD           0x0000000000042eb0 0x0000000000244eb0 0x0000000000244eb0
+                 0x0000000000001000 0x0000000000001150  RW     0x1000
+  LOAD           0x0000000000043eb0 0x0000000000246eb0 0x0000000000246eb0
                  0x00000000000000ec 0x0000000000011ab8  RW     0x1000
-  DYNAMIC        0x00000000000438b8 0x00000000002458b8 0x00000000002458b8
+  DYNAMIC        0x00000000000438e8 0x00000000002458e8 0x00000000002458e8
                  0x0000000000000190 0x0000000000000190  RW     0x8
-  GNU_RELRO      0x0000000000042e80 0x0000000000244e80 0x0000000000244e80
-                 0x0000000000001000 0x0000000000001180  R      0x1
-  GNU_EH_FRAME   0x0000000000007f34 0x0000000000207f34 0x0000000000207f34
+  GNU_RELRO      0x0000000000042eb0 0x0000000000244eb0 0x0000000000244eb0
+                 0x0000000000001000 0x0000000000001150  R      0x1
+  GNU_EH_FRAME   0x0000000000007f64 0x0000000000207f64 0x0000000000207f64
                  0x0000000000000cc4 0x0000000000000cc4  R      0x4
   GNU_STACK      0x0000000000000000 0x0000000000000000 0x0000000000000000
                  0x0000000000000000 0x0000000000000000  RW     0x0
```
Note that in the session above I had already run `./maintainers/scripts/bootstrap-files/refresh-tarballs.bash --targets=x86_64-unknown-freebsd` in my nixpkgs checkout , so `nix-build pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix -A bootstrapTools` shows the results as if it were to be rebuilt today.
