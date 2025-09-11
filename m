From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: extra-utils (part of boot/stage-1) with xfs root partition
Date: Thu, 11 Sep 2025 13:37:12 +0000
Message-ID: <441269.c3280746471@nixpkgs.nixlore.dev>
In-Reply-To: <441269@nixpkgs.nixlore.dev>
References: <441269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441269#issuecomment-3280746471
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an ideal world I think there would be a 'patch-shebang' to go with 'patchelf', but yeah, there's no obvious reason why this should have broken.

If I switch my test flake to the PR branch for #441915...

```diff
--- flake.nix.2505	2025-09-11 09:03:29.424176607 -0400
+++ flake.nix	2025-09-11 09:04:14.565531828 -0400
@@ -1,6 +1,6 @@
 {
   inputs = {
-    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
+    nixpkgs.url = "github:zackw/nixpkgs/patch-1";
   };
   outputs = { self, nixpkgs, ... }: {
     nixosConfigurations.demo = nixpkgs.lib.nixosSystem {
```

... then I see that all this XFS stuff is actually a red herring: the build log for extra-utils now ends with 

```none
testing patched programs...
+++ /nix/store/r0bg4qxspbmfa6rm874ypl465r2ffjjq-extra-utils/bin/ash -c 'echo hello world'
+++ grep 'hello world'
+ exitHandler
+ exitCode=1
+ set +e
```

Experimenting by hand,

```none
$ /nix/store/r0bg4qxspbmfa6rm874ypl465r2ffjjq-extra-utils/bin/ash -c 'echo hello world'
Segmentation fault
$ strace /nix/store/r0bg4qxspbmfa6rm874ypl465r2ffjjq-extra-utils/bin/ash -c 'echo hello world'
execve("/nix/store/r0bg4qxspbmfa6rm874ypl465r2ffjjq-extra-utils/bin/ash", ["/nix/store/r0bg4qxspbmfa6rm874yp"..., "-c", "echo hello world"], 0x7fff692c68b0 /* 72 vars */) = -1 EPERM (Operation not permitted)
+++ killed by SIGSEGV +++
```

And now I know what the problem is.  I have `/proc/sys/vm/mmap_min_addr` set to 0x0000000000400000, which is *supposed* to be the largest value you can set it to without breaking non-PIE executables.  (If I could be absolutely sure there would never be non-PIE executables on my machine I would set it to 0x0000000100000000!) But it turns out that this particular non-PIE binary wants to load stuff below that limit:

```
$ readelf -l /nix/store/r0bg4qxspbmfa6rm874ypl465r2ffjjq-extra-utils/bin/busybox

Elf file type is EXEC (Executable file)
Entry point 0x408840
There are 15 program headers, starting at offset 64

Program Headers:
  Type           Offset             VirtAddr           PhysAddr
                 FileSiz            MemSiz              Flags  Align
  PHDR           0x0000000000000040 0x00000000003ff040 0x00000000003ff040
                 0x0000000000000348 0x0000000000000348  R      0x8
  GNU_STACK      0x0000000000001000 0x0000000000000000 0x0000000000000000
                 0x0000000000000000 0x0000000000000000  RW     0x10
  LOAD           0x0000000000000000 0x00000000003ff000 0x00000000003ff000
                 0x0000000000001000 0x0000000000001000  RW     0x1000
  INTERP         0x0000000000000388 0x00000000003ff388 0x00000000003ff388
                 0x0000000000000051 0x0000000000000051  R      0x1
      [Requesting program interpreter: /nix/store/r0bg4qxspbmfa6rm874ypl465r2ffjjq-extra-utils/lib/ld-linux-x86-64.so.2]
  NOTE           0x00000000000003e0 0x00000000003ff3e0 0x00000000003ff3e0
                 0x0000000000000024 0x0000000000000024  R      0x4
  NOTE           0x0000000000000408 0x00000000003ff408 0x00000000003ff408
                 0x0000000000000040 0x0000000000000040  R      0x8
  LOAD           0x0000000000001000 0x0000000000400000 0x0000000000400000
                 0x0000000000006fd0 0x0000000000006fd0  R      0x1000
  GNU_PROPERTY   0x0000000000001350 0x0000000000400350 0x0000000000400350
                 0x0000000000000040 0x0000000000000040  R      0x8
  LOAD           0x0000000000008000 0x0000000000407000 0x0000000000407000
                 0x00000000000cb9e1 0x00000000000cb9e1  R E    0x1000
  LOAD           0x00000000000d4000 0x00000000004d3000 0x00000000004d3000
                 0x0000000000028738 0x0000000000028738  R      0x1000
  GNU_EH_FRAME   0x00000000000fc668 0x00000000004fb668 0x00000000004fb668
                 0x000000000000002c 0x000000000000002c  R      0x4
  NOTE           0x00000000000fc718 0x00000000004fb718 0x00000000004fb718
                 0x0000000000000020 0x0000000000000020  R      0x4
  LOAD           0x00000000000fd160 0x00000000004fc160 0x00000000004fc160
                 0x00000000000040fb 0x00000000000047a8  RW     0x1000
  GNU_RELRO      0x00000000000fd160 0x00000000004fc160 0x00000000004fc160
                 0x0000000000003ea0 0x0000000000003ea0  R      0x1
  DYNAMIC        0x0000000000100108 0x00000000004ff108 0x00000000004ff108
                 0x0000000000000230 0x0000000000000230  RW     0x8
```

The important thing in this readout is the values in the "VirtAddr" column for rows labeled LOAD.  For example, this

```
  LOAD           0x0000000000000000 0x00000000003ff000 0x00000000003ff000
                 0x0000000000001000 0x0000000000001000  RW     0x1000
```

means that the kernel is going to try to mmap() 0x1000 bytes of the file at the _fixed_ virtual address 0x00000000003ff000 -- one page _below_ the 0x0000000000400000 limit that I set.  If I change `/proc/sys/vm/mmap_min_addr` to 0x00000000003ff000 then the build goes through successfully. So this explains why I'm having problems and you aren't.

This is still a bug, but it's a bug in _patchelf_, not the boot/stage-1 module.  patchelf is not honoring the ABI requirement that fixed-position executables load starting from 0x0000000000400000 on up.  The program header table for the unpatched busybox ash doesn't have any LOAD segments with addresses below 0x0000000000400000:

```
$ readelf -l /nix/store/3v58nb3cwghbi986nia32i4vrksn6ipl-busybox-1.36.1/bin/ash

Elf file type is EXEC (Executable file)
Entry point 0x408840
There are 14 program headers, starting at offset 64

Program Headers:
  Type           Offset             VirtAddr           PhysAddr
                 FileSiz            MemSiz              Flags  Align
  PHDR           0x0000000000000040 0x0000000000400040 0x0000000000400040
                 0x0000000000000310 0x0000000000000310  R      0x8
  INTERP         0x00000000000003b4 0x00000000004003b4 0x00000000004003b4
                 0x0000000000000053 0x0000000000000053  R      0x1
      [Requesting program interpreter: /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/ld-linux-x86-64.so.2]
  LOAD           0x0000000000000000 0x0000000000400000 0x0000000000400000
                 0x0000000000006fd0 0x0000000000006fd0  R      0x1000
  LOAD           0x0000000000007000 0x0000000000407000 0x0000000000407000
                 0x00000000000cb9e1 0x00000000000cb9e1  R E    0x1000
  LOAD           0x00000000000d3000 0x00000000004d3000 0x00000000004d3000
                 0x0000000000028738 0x0000000000028738  R      0x1000
  LOAD           0x00000000000fc160 0x00000000004fc160 0x00000000004fc160
                 0x00000000000040fb 0x00000000000047a8  RW     0x1000
  DYNAMIC        0x00000000000ff108 0x00000000004ff108 0x00000000004ff108
                 0x0000000000000230 0x0000000000000230  RW     0x8
  NOTE           0x0000000000000350 0x0000000000400350 0x0000000000400350
                 0x0000000000000040 0x0000000000000040  R      0x8
  NOTE           0x0000000000000390 0x0000000000400390 0x0000000000400390
                 0x0000000000000024 0x0000000000000024  R      0x4
  NOTE           0x00000000000fb718 0x00000000004fb718 0x00000000004fb718
                 0x0000000000000020 0x0000000000000020  R      0x4
  GNU_PROPERTY   0x0000000000000350 0x0000000000400350 0x0000000000400350
                 0x0000000000000040 0x0000000000000040  R      0x8
  GNU_EH_FRAME   0x00000000000fb668 0x00000000004fb668 0x00000000004fb668
                 0x000000000000002c 0x000000000000002c  R      0x4
  GNU_STACK      0x0000000000000000 0x0000000000000000 0x0000000000000000
                 0x0000000000000000 0x0000000000000000  RW     0x10
  GNU_RELRO      0x00000000000fc160 0x00000000004fc160 0x00000000004fc160
                 0x0000000000003ea0 0x0000000000003ea0  R      0x1
```

I don't know how patchelf works, but I can't think of any good reason why it should need to mess with the program header table _at all_.  It _should_ be able to do what it does by messing with the _contents_ of the INTERP and DYNAMIC segments and nothing else.

I'll investigate a bit further and then file a bug on patchelf.  This issue can probably be closed.
