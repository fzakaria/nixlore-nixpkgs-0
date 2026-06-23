From: "haodeon" <haodeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Tue, 23 Jun 2026 12:57:07 +0000
Message-ID: <520383.c4779425160@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4779425160
X-GitHub-Login: haodeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On WSL1 it does not segfault like on WSL2. Instead, the wrapper fails to execve the Bun-compiled standalone with ENOEXEC:

```
execve("/nix/store/qwaln804k1cgacmzzrgkj7g7shcixg5i-opencode-1.17.7/bin/.opencode-wrapped", ["opencode", "--version"], 0x7fffe0d52310 /* 96 vars */) = -1 ENOEXEC (Exec format error)
```

Applying @sonowz’s workaround to .opencode-wrapped makes it executable on WSL1:

```
patchelf --set-interpreter $(patchelf --print-interpreter /tmp/opencode-fixed) /tmp/opencode-fixed
```

In my case this appears to work because patchelf rewrites/reorders the ELF program headers. Before the rewrite, the .bun LOAD segment appears before the lower-offset LOAD segments. After the rewrite, the LOAD segments are in a more conventional order, with the large .bun segment moved later.

Before:

```
[nix-shell:/tmp]$ readelf -l /nix/store/qwaln804k1cgacmzzrgkj7g7shcixg5i-opencode-1.17.7/bin/.opencode-wrapped | head -40

Elf file type is EXEC (Executable file)
Entry point 0x2b20c00
There are 10 program headers, starting at offset 64

Program Headers:
  Type           Offset             VirtAddr           PhysAddr
                 FileSiz            MemSiz              Flags  Align
  PHDR           0x0000000000000040 0x00000000001ff040 0x00000000001ff040
                 0x0000000000000230 0x0000000000000230  R      0x8
  LOAD           0x000000000611a000 0x0000000006511000 0x0000000006511000
                 0x0000000003c4e000 0x0000000003c4e000  R      0x1000
  LOAD           0x0000000000000000 0x00000000001ff000 0x00000000001ff000
                 0x0000000000001000 0x0000000000001000  RW     0x1000
  INTERP         0x0000000000000270 0x00000000001ff270 0x00000000001ff270
                 0x0000000000000053 0x0000000000000053  R      0x1
      [Requesting program interpreter: /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/ld-linux-x86-64.so.2]
  LOAD           0x0000000000001000 0x0000000000200000 0x0000000000200000
                 0x0000000002806560 0x0000000002806560  R      0x1000
  NOTE           0x0000000000001254 0x0000000000200254 0x0000000000200254
                 0x0000000000000044 0x0000000000000044  R      0x4
  LOAD           0x0000000002809c00 0x0000000002b20c00 0x0000000002b20c00
                 0x000000000386f210 0x000000000386f210  R E    0x1000
  LOAD           0x0000000006079e10 0x0000000006390e10 0x0000000006390e10
                 0x0000000000095a80 0x0000000000180038  RW     0x1000
  TLS            0x0000000006079e10 0x0000000006390e10 0x0000000006390e10
                 0x0000000000000248 0x000000000004eb89  R      0x10
  DYNAMIC        0x000000000610d000 0x0000000006424000 0x0000000006424000
                 0x00000000000001f0 0x00000000000001f0  RW     0x8

 Section to Segment mapping:
  Segment Sections...
   00
   01     .bun
   02     .interp
   03     .interp
   04     .note.ABI-tag .note.gnu.build-id .dynsym .gnu.version .gnu.version_d .gnu.version_r .gnu.hash .hash .dynstr .rela.dyn .rela.plt .rodata
   05     .note.ABI-tag .note.gnu.build-id
   06     .text .init .fini .plt
   07     .tdata .tm_clone_table .data .fini_array .init_array .data.rel.ro __DATA,__jsc_opcodes __DATA,__wtf_config .dynamic .got .got.plt .bss
```

After:

```

[nix-shell:/tmp]$ readelf -l /nix/store/qwaln804k1cgacmzzrgkj7g7shcixg5i-opencode-1.17.7/bin/.opencode-wrapped

Elf file type is EXEC (Executable file)
Entry point 0x2b20c00
There are 10 program headers, starting at offset 64

Program Headers:
  Type           Offset             VirtAddr           PhysAddr
                 FileSiz            MemSiz              Flags  Align
  PHDR           0x0000000000000040 0x00000000001ff040 0x00000000001ff040
                 0x0000000000000230 0x0000000000000230  R      0x8
  LOAD           0x0000000000000000 0x00000000001ff000 0x00000000001ff000
                 0x0000000000001000 0x0000000000001000  RW     0x1000
  INTERP         0x0000000000000270 0x00000000001ff270 0x00000000001ff270
                 0x0000000000000053 0x0000000000000053  R      0x1
      [Requesting program interpreter: /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/ld-linux-x86-64.so.2]
  LOAD           0x0000000000001000 0x0000000000200000 0x0000000000200000
                 0x0000000002806560 0x0000000002806560  R      0x1000
  NOTE           0x0000000000001254 0x0000000000200254 0x0000000000200254
                 0x0000000000000044 0x0000000000000044  R      0x4
  LOAD           0x0000000002809c00 0x0000000002b20c00 0x0000000002b20c00
                 0x000000000386f210 0x000000000386f210  R E    0x1000
  LOAD           0x0000000006079e10 0x0000000006390e10 0x0000000006390e10
                 0x0000000000095a80 0x0000000000180038  RW     0x1000
  TLS            0x0000000006079e10 0x0000000006390e10 0x0000000006390e10
                 0x0000000000000248 0x000000000004eb89  R      0x10
  DYNAMIC        0x000000000610d000 0x0000000006424000 0x0000000006424000
                 0x00000000000001f0 0x00000000000001f0  RW     0x8
  LOAD           0x000000000611a000 0x0000000006511000 0x0000000006511000
                 0x0000000003c4e000 0x0000000003c4e000  R      0x1000

 Section to Segment mapping:
  Segment Sections...
   00
   01     .interp
   02     .interp
   03     .note.ABI-tag .note.gnu.build-id .dynsym .gnu.version .gnu.version_d .gnu.version_r .gnu.hash .hash .dynstr .rela.dyn .rela.plt .rodata
   04     .note.ABI-tag .note.gnu.build-id
   05     .text .init .fini .plt
   06     .tdata .tm_clone_table .data .fini_array .init_array .data.rel.ro __DATA,__jsc_opcodes __DATA,__wtf_config .dynamic .got .got.plt .bss
   07     .tdata .tbss
   08     .dynamic
   09     .bun
```
