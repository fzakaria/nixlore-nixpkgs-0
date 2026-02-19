From: "NikitosKey" <NikitosKey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add aarch64 lmstudio package
Date: Thu, 19 Feb 2026 19:42:08 +0000
Message-ID: <491906.c3929515446@nixpkgs.nixlore.dev>
In-Reply-To: <491906@nixpkgs.nixlore.dev>
References: <491906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491906#issuecomment-3929515446
X-GitHub-Login: NikitosKey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I noticed that the lms is not working.
```shell
nikitoskey@macbookpro ~/D/nixpkgs (lmstudio-aarch64) [SIGSEGV]> lms
fish: Job 1, 'lms' terminated by signal SIGSEGV (Address boundary error)
```
I don't know, how to fix it.
```shell
nikitoskey@macbookpro ~> strace lms
execve("/etc/profiles/per-user/nikitoskey/bin/lms", ["lms"], 0x7fffe1f943d0 /* 71 vars */) = 0
brk(NULL)                               = 0x2c224000
faccessat(AT_FDCWD, "/etc/ld-nix.so.preload", R_OK) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jfkqs1b3zk8jhcip2j88ma0idbnw0jhw-pipewire-1.4.9-jack/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jfkqs1b3zk8jhcip2j88ma0idbnw0jhw-pipewire-1.4.9-jack/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/j9nz3m8hqnyjjj5zxz5qvmd35g37rjyi-gcc-15.2.0-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/j9nz3m8hqnyjjj5zxz5qvmd35g37rjyi-gcc-15.2.0-lib/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/j9nz3m8hqnyjjj5zxz5qvmd35g37rjyi-gcc-15.2.0-lib/lib64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/j9nz3m8hqnyjjj5zxz5qvmd35g37rjyi-gcc-15.2.0-lib/lib64/", 0x7fffeb3b09b0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rpgwfnf7q0bc4x4xjp4mjhq5qpxj11ja-lmstudio-0.4.2-2/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/rpgwfnf7q0bc4x4xjp4mjhq5qpxj11ja-lmstudio-0.4.2-2/lib/", 0x7fffeb3b09b0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z6pz4znvbr103fln95y5xg1syb864x1i-glibc-2.42-47/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z6pz4znvbr103fln95y5xg1syb864x1i-glibc-2.42-47/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0\267\0\1\0\0\0\300g\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=2257792, ...}) = 0
mmap(NULL, 2023440, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7fff515c4000
mmap(0x7fff515d0000, 1957904, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7fff515d0000
munmap(0x7fff515c4000, 49152)           = 0
munmap(0x7fff517b0000, 8208)            = 0
mprotect(0x7fff51788000, 81920, PROT_NONE) = 0
mmap(0x7fff5179c000, 32768, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1bc000) = 0x7fff5179c000
mmap(0x7fff517a4000, 40976, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fff517a4000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/jfkqs1b3zk8jhcip2j88ma0idbnw0jhw-pipewire-1.4.9-jack/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/j9nz3m8hqnyjjj5zxz5qvmd35g37rjyi-gcc-15.2.0-lib/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z6pz4znvbr103fln95y5xg1syb864x1i-glibc-2.42-47/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0\267\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=70080, ...}) = 0
mmap(NULL, 196624, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7fff5159c000
mmap(0x7fff515a0000, 131088, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7fff515a0000
munmap(0x7fff5159c000, 16384)           = 0
munmap(0x7fff515c4000, 32784)           = 0
mprotect(0x7fff515a4000, 98304, PROT_NONE) = 0
mmap(0x7fff515bc000, 32768, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc000) = 0x7fff515bc000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/jfkqs1b3zk8jhcip2j88ma0idbnw0jhw-pipewire-1.4.9-jack/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/j9nz3m8hqnyjjj5zxz5qvmd35g37rjyi-gcc-15.2.0-lib/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z6pz4znvbr103fln95y5xg1syb864x1i-glibc-2.42-47/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0\267\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=69704, ...}) = 0
mmap(NULL, 196624, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7fff5156c000
mmap(0x7fff51570000, 131088, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7fff51570000
munmap(0x7fff5156c000, 16384)           = 0
munmap(0x7fff51594000, 32784)           = 0
mprotect(0x7fff51574000, 98304, PROT_NONE) = 0
mmap(0x7fff5158c000, 32768, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc000) = 0x7fff5158c000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/jfkqs1b3zk8jhcip2j88ma0idbnw0jhw-pipewire-1.4.9-jack/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/j9nz3m8hqnyjjj5zxz5qvmd35g37rjyi-gcc-15.2.0-lib/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z6pz4znvbr103fln95y5xg1syb864x1i-glibc-2.42-47/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0\267\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=769664, ...}) = 0
mmap(NULL, 786456, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_DENYWRITE, -1, 0) = 0x7fff514ac000
mmap(0x7fff514b0000, 720920, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0) = 0x7fff514b0000
munmap(0x7fff514ac000, 16384)           = 0
munmap(0x7fff51564000, 32792)           = 0
mprotect(0x7fff51548000, 81920, PROT_NONE) = 0
mmap(0x7fff5155c000, 32768, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9c000) = 0x7fff5155c000
close(3)                                = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x5878bde0} ---
+++ killed by SIGSEGV (core dumped) +++
fish: Job 1, 'strace lms' terminated
```
It looks like a glibc version mismatch. But I'm not sure.
