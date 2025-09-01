From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: install man pages
Date: Mon, 01 Sep 2025 11:22:26 +0000
Message-ID: <439147.c3241992280@nixpkgs.nixlore.dev>
In-Reply-To: <439147@nixpkgs.nixlore.dev>
References: <439147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439147#issuecomment-3241992280
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439147`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/17376086904

---
### `x86_64-linux`

  :x: 1 package failed to build:

- refind

---

Error logs: `x86_64-linux`

refind
<pre>make DRIVERNAME=btrfs -f Make.gnuefi
make[2]: Entering directory &#x27;/build/refind-0.14.2/filesystems&#x27;
gcc -Os -fno-strict-aliasing -fno-tree-loop-distribute-patterns -fno-stack-protector -fshort-wchar -Wall -DEFIX64 -DEFI_FUNCTION_WRAPPER -m64 -mno-red-zone  -fpic -I/nix/store/53vgkndjapdlbvv3lcana5fqk9f03jid-gnu-efi-3.0.19/include/efi -I/nix/store/53vgkndjapdlbvv3lcana5fqk9f03jid-gnu-efi-3.0.19/include/efi/x86_64 -I/nix/store/53vgkndjapdlbvv3lcana5fqk9f03jid-gnu-efi-3.0.19/include/efi/protocol -I../include -I../refind -I../libeg -I../mok -I../gzip -DFSTYPE=btrfs -I.  &quot;-DEFIAPI=__attribute__((ms_abi))&quot;  \
      -D__MAKEWITH_GNUEFI -c fsw_efi.c -o fsw_efi.o
gcc -Os -fno-strict-aliasing -fno-tree-loop-distribute-patterns -fno-stack-protector -fshort-wchar -Wall -DEFIX64 -DEFI_FUNCTION_WRAPPER -m64 -mno-red-zone  -fpic -I/nix/store/53vgkndjapdlbvv3lcana5fqk9f03jid-gnu-efi-3.0.19/include/efi -I/nix/store/53vgkndjapdlbvv3lcana5fqk9f03jid-gnu-efi-3.0.19/include/efi/x86_64 -I/nix/store/53vgkndjapdlbvv3lcana5fqk9f03jid-gnu-efi-3.0.19/include/efi/protocol -I../include -I../refind -I../libeg -I../mok -I../gzip -DFSTYPE=btrfs -I.  &quot;-DEFIAPI=__attribute__((ms_abi))&quot;  \
      -D__MAKEWITH_GNUEFI -c fsw_btrfs.c -o fsw_btrfs.o
ld -T /nix/store/53vgkndjapdlbvv3lcana5fqk9f03jid-gnu-efi-3.0.19/lib/elf_x86_64_efi.lds -shared -Bsymbolic -nostdlib -L/nix/store/53vgkndjapdlbvv3lcana5fqk9f03jid-gnu-efi-3.0.19/lib -L/nix/store/53vgkndjapdlbvv3lcana5fqk9f03jid-gnu-efi-3.0.19/lib /nix/store/53vgkndjapdlbvv3lcana5fqk9f03jid-gnu-efi-3.0.19/lib/crt0-efi-x86_64.o -znocombreloc -zdefs  fsw_core.o fsw_efi.o fsw_efi_lib.o fsw_lib.o fsw_btrfs.o -o btrfs_x64.so  -lefi -lgnuefi /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0/libgcc.a
objcopy -j .text -j .sdata -j .data -j .dynamic -j .dynsym -j .rodata \
           -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
	   -j .reloc --strip-unneeded --target=efi-bsdrv-x86_64 btrfs_x64.so btrfs_x64.efi
objcopy --preserve-dates --add-section .sbat=./../refind-sbat.csv \
	   --adjust-section-vma .sbat+10000000 btrfs_x64.efi
chmod a-x btrfs_x64.efi
mkdir -p ../drivers_x64
cp btrfs_x64.efi ../drivers_x64
make[2]: Leaving directory &#x27;/build/refind-0.14.2/filesystems&#x27;
make[1]: Leaving directory &#x27;/build/refind-0.14.2/filesystems&#x27;
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot create directory &#x27;/share&#x27;: Permission denied</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- refind

---

Error logs: `aarch64-linux`

refind
<pre>   14 | #define sys_memmove fsw_memcpy
      |                     ^~~~~~~~~~
zstd/zstd_decompress.c:1167:25: note: in expansion of macro &#x27;sys_memmove&#x27;
 1167 |                         sys_memmove(oLitEnd, match, length1);
      |                         ^~~~~~~~~~~
ld -T /nix/store/kasipw8q6n1qz55bjcx0zgqpcdbvqjxl-gnu-efi-3.0.19/lib/elf_aarch64_efi.lds -shared -Bsymbolic -nostdlib -L/nix/store/kasipw8q6n1qz55bjcx0zgqpcdbvqjxl-gnu-efi-3.0.19/lib -L/nix/store/kasipw8q6n1qz55bjcx0zgqpcdbvqjxl-gnu-efi-3.0.19/lib /nix/store/kasipw8q6n1qz55bjcx0zgqpcdbvqjxl-gnu-efi-3.0.19/lib/crt0-efi-aarch64.o -defsym=EFI_SUBSYSTEM=0xb fsw_core.o fsw_efi.o fsw_efi_lib.o fsw_lib.o fsw_btrfs.o -o btrfs_aa64.so  -lefi -lgnuefi /nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/lib/gcc/aarch64-unknown-linux-gnu/14.3.0/libgcc.a
/nix/store/p0df96h3w2hldhwii0bmspmysdcp6kl0-binutils-2.44/bin/ld: warning: btrfs_aa64.so has a LOAD segment with RWX permissions
objcopy -j .text -j .sdata -j .data -j .dynamic -j .dynsym -j .rodata \
           -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
	   -j .reloc --strip-unneeded --target=efi-bsdrv-aarch64 btrfs_aa64.so btrfs_aa64.efi
objcopy --preserve-dates --add-section .sbat=./../refind-sbat.csv \
	   --adjust-section-vma .sbat+10000000 btrfs_aa64.efi
chmod a-x btrfs_aa64.efi
mkdir -p ../drivers_aa64
cp btrfs_aa64.efi ../drivers_aa64
make[2]: Leaving directory &#x27;/build/refind-0.14.2/filesystems&#x27;
make[1]: Leaving directory &#x27;/build/refind-0.14.2/filesystems&#x27;
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot create directory &#x27;/share&#x27;: Permission denied</pre>
