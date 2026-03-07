From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.sqlite
Date: Sat, 07 Mar 2026 15:10:32 +0000
Message-ID: <495182.c4016674626@nixpkgs.nixlore.dev>
In-Reply-To: <495182@nixpkgs.nixlore.dev>
References: <495182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495182#issuecomment-4016674626
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Simple Reproducer

Building sqlite and running it's tests takes too long to be practical for debugging this issue.

With the following nix code inserted as `nixpkgs/pkgs/by-name/te/test-pthread/package.nix`,
we can build a reproducer with `nix build .#test-pthread`.
```nix
{
  stdenv,
  writeText,
}:

let
  main_c = writeText "main.c" ''
    #include <stdio.h>
    #include <pthread.h>

    int main() {
        puts("hello world");
        pthread_exit(NULL);
    }
  '';
in
stdenv.mkDerivation {
  pname = "test-pthread";
  version = "1";

  dontUnpack = true;

  buildPhase = ''
    $CC $CFLAGS $LDFLAGS ${main_c} -o test-pthread
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp test-pthread $out/bin
  '';
}
```
```bash
nix build -L .#pkgsLLVM.test-pthread && rm -f llvm-test-pthread && mv result llvm-test-pthread
nix build -L .#test-pthread && rm -f gnu-test-pthread && mv result gnu-test-pthread
```
## Observations

The nixpkgs glibc package documents special behaviour around libgcc_s.so in [pkgs/development/libraries/glibc/default.nix](https://github.com/NixOS/nixpkgs/blob/d2acf504d602c98f5ec2518dacea4f35e5a4e50f/pkgs/development/libraries/glibc/default.nix#L96-L115).
Because glibc only dlloads the libgcc from trusted directories, it's path is explicitly added to `user-defined-trusted-dirs`.

From the strace it looks like the libgcc is found and successfully mapped.
```
$ strace ./llvm-test-pthread/bin/test-pthread
...
write(1, "hello world\n", 12hello world
)           = 12
openat(AT_FDCWD, "/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-glibc-x86_64-unknown-linux-gnu-2.42-51/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-glibc-x86_64-unknown-linux-gnu-2.42-51/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb-libgcc-x86_64-unknown-linux-gnu-15.2.0/lib/glibc-hwcaps/x86-64-v3/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb-libgcc-x86_64-unknown-linux-gnu-15.2.0/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd056789b0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb-libgcc-x86_64-unknown-linux-gnu-15.2.0/lib/glibc-hwcaps/x86-64-v2/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb-libgcc-x86_64-unknown-linux-gnu-15.2.0/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd056789b0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb-libgcc-x86_64-unknown-linux-gnu-15.2.0/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0444, st_size=195744, ...}) = 0
mmap(NULL, 184600, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f80fc99d000
mmap(0x7f80fc9a1000, 147456, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f80fc9a1000
mmap(0x7f80fc9c5000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f80fc9c5000
mmap(0x7f80fc9c9000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2b000) = 0x7f80fc9c9000
close(3)                                = 0
munmap(0x7f80fc99d000, 184600)          = 0
writev(2, [{iov_base="libgcc_s.so.1 must be installed "..., iov_len=57}], 1libgcc_s.so.1 must be installed for pthread_exit to work
) = 57
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f80fc9ca000
gettid()                                = 3230179
getpid()                                = 3230179
tgkill(3230179, 3230179, SIGABRT)       = 0
--- SIGABRT {si_signo=SIGABRT, si_code=SI_TKILL, si_pid=3230179, si_uid=1000} ---
+++ killed by SIGABRT (core dumped) +++
```
But in the debugger we can observe how `__libc_dlopen_mode()` is called to open libgcc, but fails (it returns `NULL`).
```
$ gdb -q ./llvm-test-pthread/bin/test-pthread
Reading symbols from ./llvm-test-pthread/bin/test-pthread...
(No debugging symbols found in ./llvm-test-pthread/bin/test-pthread)
(gdb) b __libc_dlopen_mode
❌️ Function "__libc_dlopen_mode" not defined.
Make breakpoint pending on future shared library load? (y or [n]) y
Breakpoint 1 (__libc_dlopen_mode) pending.
(gdb) r
Starting program: /nix/store/cccccccccccccccccccccccccccccccc-test-pthread-x86_64-unknown-linux-gnu-1/bin/test-pthread 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/dddddddddddddddddddddddddddddddd-glibc-2.42-47/lib/libthread_db.so.1".
hello world

Breakpoint 1, 0x00007ffff7f19960 in __libc_dlopen_mode () from /nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-glibc-x86_64-unknown-linux-gnu-2.42-51/lib/libc.so.6
(gdb) info reg rdi rsi
rdi            0x7ffff7f63e38      140737353498168
rsi            0x80000002          2147483650
(gdb) print (char *)$rdi
$1 = 0x7ffff7f63e38 "libgcc_s.so.1"
(gdb) finish
Run till exit from #0  0x00007ffff7f19960 in __libc_dlopen_mode () from /nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-glibc-x86_64-unknown-linux-gnu-2.42-51/lib/libc.so.6
0x00007ffff7ec8789 in __libc_unwind_link_get () from /nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-glibc-x86_64-unknown-linux-gnu-2.42-51/lib/libc.so.6
(gdb) info reg rax
rax            0x0                 0
(gdb)
```
### Callstack Overview

Details of the exception handling mechanisms were omitted.

- `main`
- `pthread_exit(NULL)` in [glibc/nptl/pthread_exit.c:25](https://github.com/bminor/glibc/blob/glibc-2.42/nptl/pthread_exit.c#L25)
- `__libc_unwind_link_get(void)` in [glibc/misc/unwind-link.c:41](https://github.com/bminor/glibc/blob/glibc-2.42/misc/unwind-link.c#L41))
- `__libc_dlopen_mode("libgcc_s.so.1", RTLD_NOW | __RTLD_DLOPEN)` in [glibc/elf/dl-libc.c:151](https://github.com/bminor/glibc/blob/glibc-2.42/elf/dl-libc.c#L151)
- `do_dlopen()` in [glibc/elf/dl-libc.c:91](https://github.com/bminor/glibc/blob/glibc-2.42/elf/dl-libc.c#L91)
- `_dl_open()`
- `dl_open_worker`
- `dl_open_worker_begin`
- `_dl_map_new_object` (uses `open_path` to successfully open `libgcc_s.so.1` as fd 3)
- `_dl_map_object_from_fd`
- `_dl_signal_error` in [glibc/elf/dl-catch.c:112](https://github.com/bminor/glibc/blob/glibc-2.42/elf/dl-catch.c#L112)

Finally `_dl_signal_error` gets called with the errstring "cannot enable executable stack as shared object requires".
```
   0x7ffff7fcd755 <_dl_map_object_from_fd+2421>    mov    edi, dword ptr [rbp - 0x124]     EDI, [0x7fffffffa9bc] => 0x16
   0x7ffff7fcd75b <_dl_map_object_from_fd+2427>    mov    rcx, r15                         RCX => 0x7ffff7ff2d50 ◂— 'cannot enable executable stack as shared object re...'
   0x7ffff7fcd75e <_dl_map_object_from_fd+2430>    xor    edx, edx                         EDX => 0
   0x7ffff7fcd760 <_dl_map_object_from_fd+2432>    mov    rsi, qword ptr [rbp - 0xe8]      RSI, [0x7fffffffa9f8] => 0x7ffff7f63e38 ◂— 'libgcc_s.so.1'
 ► 0x7ffff7fcd767 <_dl_map_object_from_fd+2439>    call   _dl_signal_error            <_dl_signal_error>
        rdi: 0x16
        rsi: 0x7ffff7f63e38 ◂— 'libgcc_s.so.1'
        rdx: 0
        rcx: 0x7ffff7ff2d50 ◂— 'cannot enable executable stack as shared object requires'
```
We can confirm with `readelf` that `GNU_STACK` is executable.
```
% nix-store --query -R llvm-test-pthread | grep libgcc
/nix/store/0idd6k6jn6l05mh284bpdq0widn9pf06-libgcc-x86_64-unknown-linux-gnu-15.2.0
% readelf -l /nix/store/0idd6k6jn6l05mh284bpdq0widn9pf06-libgcc-x86_64-unknown-linux-gnu-15.2.0/lib/libgcc_s.so.1
Elf file type is DYN (Shared object file)
Entry point 0x0
There are 11 program headers, starting at offset 64

Program Headers:
  Type           Offset             VirtAddr           PhysAddr
                 FileSiz            MemSiz              Flags  Align
  LOAD           0x0000000000000000 0x0000000000000000 0x0000000000000000
                 0x0000000000003850 0x0000000000003850  R      0x1000
  LOAD           0x0000000000004000 0x0000000000004000 0x0000000000004000
                 0x00000000000237b8 0x00000000000237b8  R E    0x1000
  LOAD           0x0000000000028000 0x0000000000028000 0x0000000000028000
                 0x00000000000039bc 0x00000000000039bc  R      0x1000
  LOAD           0x000000000002bc30 0x000000000002cc30 0x000000000002cc30
                 0x00000000000003e8 0x00000000000004e8  RW     0x1000
  DYNAMIC        0x000000000002bc50 0x000000000002cc50 0x000000000002cc50
                 0x0000000000000200 0x0000000000000200  RW     0x8
  NOTE           0x0000000000028b50 0x0000000000028b50 0x0000000000028b50
                 0x0000000000000030 0x0000000000000030  R      0x8
  TLS            0x000000000002bc30 0x000000000002cc30 0x000000000002cc30
                 0x0000000000000000 0x0000000000000008  R      0x8
  GNU_PROPERTY   0x0000000000028b50 0x0000000000028b50 0x0000000000028b50
                 0x0000000000000030 0x0000000000000030  R      0x8
  GNU_EH_FRAME   0x0000000000028b80 0x0000000000028b80 0x0000000000028b80
                 0x00000000000007ec 0x00000000000007ec  R      0x4
  GNU_STACK      0x0000000000000000 0x0000000000000000 0x0000000000000000
                 0x0000000000000000 0x0000000000000000  RWE    0x10
  GNU_RELRO      0x000000000002bc30 0x000000000002cc30 0x000000000002cc30
                 0x00000000000003d0 0x00000000000003d0  R      0x1

 Section to Segment mapping:
  Segment Sections...
   00     .hash .gnu.hash .dynsym .dynstr .gnu.version .gnu.version_d .rela.dyn .rela.plt 
   01     .init .plt .plt.got .text .fini 
   02     .rodata .note.gnu.property .eh_frame_hdr .eh_frame 
   03     .init_array .fini_array .dynamic .got .data .tm_clone_table .bss 
   04     .dynamic 
   05     .note.gnu.property 
   06     .tbss 
   07     .note.gnu.property 
   08     .eh_frame_hdr 
   09     
   10     .init_array .fini_array .dynamic .got
```
## Solution?

Attempt to replace glibc's libgcc with something else that provides unwinding. The LLVM libunwind package has the option `doFakeLibgcc`, which is enabled by default in pkgsLLVM.

Currently I am struggling to figure out where and how I could replace libgcc.
I can build a glibc that looks like what I want. But was not yet able to try it out.
```
pkgsLLVM.glibc.override { libgcc = pkgsLLVM.llvmPackages.libunwind; }
```
