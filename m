From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: connman: Segmentation fault when running `connmanctl` interactively
Date: Thu, 29 Jan 2026 10:10:46 +0000
Message-ID: <480215.c3816685879@nixpkgs.nixlore.dev>
In-Reply-To: <480215@nixpkgs.nixlore.dev>
References: <480215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480215#issuecomment-3816685879
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am affected too. I can provide some information using `strace`. The program segfaults when run both as standard user and `root`.

Build `connman`:

``` shell
nix build '/nix/store/ws6jqxhhvy2nzjqmp7h8a1546ygrsfk6-source?lastModified=1769089682&narHash=sha256-9yA/LIuAVQq0lXelrZPjLuLVuZdm03p8tfmHhnDIkms%3D&rev=078d69f03934859a181e81ba987c2bb033eebfc5#connman'
```

Run `commmanctl` with `strace`:

```
strace ./result/bin/connmanctl
execve("./result/bin/connmanctl", ["./result/bin/connmanctl"], 0x7ffec7f897b0 /* 83 vars */) = 0
brk(NULL)                               = 0x558455635000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7ff5fd59c000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1g9vk97g19sdjqv4srcc4qw91bkb3zdf-dbus-1.14.10-lib/lib/glibc-hwcaps/x86-64-v3/libdbus-1.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/1g9vk97g19sdjqv4srcc4qw91bkb3zdf-dbus-1.14.10-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffff48b3210, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1g9vk97g19sdjqv4srcc4qw91bkb3zdf-dbus-1.14.10-lib/lib/glibc-hwcaps/x86-64-v2/libdbus-1.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/1g9vk97g19sdjqv4srcc4qw91bkb3zdf-dbus-1.14.10-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffff48b3210, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1g9vk97g19sdjqv4srcc4qw91bkb3zdf-dbus-1.14.10-lib/lib/libdbus-1.so.3", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=427112, ...}) = 0
mmap(NULL, 361168, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff5fd543000
mmap(0x7ff5fd552000, 212992, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xf000) = 0x7ff5fd552000
mmap(0x7ff5fd586000, 77824, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x43000) = 0x7ff5fd586000
mmap(0x7ff5fd599000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x55000) = 0x7ff5fd599000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/1g9vk97g19sdjqv4srcc4qw91bkb3zdf-dbus-1.14.10-lib/lib/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/glibc-hwcaps/x86-64-v3/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/glibc-hwcaps/x86-64-v3/", 0x7ffff48b31f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/glibc-hwcaps/x86-64-v2/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/glibc-hwcaps/x86-64-v2/", 0x7ffff48b31f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libglib-2.0.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1621776, ...}) = 0
mmap(NULL, 1442440, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff5fd3e2000
mmap(0x7ff5fd405000, 696320, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x23000) = 0x7ff5fd405000
mmap(0x7ff5fd4af000, 593920, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xcd000) = 0x7ff5fd4af000
mmap(0x7ff5fd540000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15e000) = 0x7ff5fd540000
mmap(0x7ff5fd542000, 648, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7ff5fd542000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/1g9vk97g19sdjqv4srcc4qw91bkb3zdf-dbus-1.14.10-lib/lib/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gwyr8gxfj0rm2hnvx47zlfy5xvlwsd05-readline-8.3p1/lib/glibc-hwcaps/x86-64-v3/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/gwyr8gxfj0rm2hnvx47zlfy5xvlwsd05-readline-8.3p1/lib/glibc-hwcaps/x86-64-v3/", 0x7ffff48b31d0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gwyr8gxfj0rm2hnvx47zlfy5xvlwsd05-readline-8.3p1/lib/glibc-hwcaps/x86-64-v2/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/gwyr8gxfj0rm2hnvx47zlfy5xvlwsd05-readline-8.3p1/lib/glibc-hwcaps/x86-64-v2/", 0x7ffff48b31d0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gwyr8gxfj0rm2hnvx47zlfy5xvlwsd05-readline-8.3p1/lib/libreadline.so.8", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=441776, ...}) = 0
mmap(NULL, 392288, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff5fd382000
mmap(0x7ff5fd39b000, 212992, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x19000) = 0x7ff5fd39b000
mmap(0x7ff5fd3cf000, 36864, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4d000) = 0x7ff5fd3cf000
mmap(0x7ff5fd3d8000, 36864, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x56000) = 0x7ff5fd3d8000
mmap(0x7ff5fd3e1000, 3168, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7ff5fd3e1000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/1g9vk97g19sdjqv4srcc4qw91bkb3zdf-dbus-1.14.10-lib/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gwyr8gxfj0rm2hnvx47zlfy5xvlwsd05-readline-8.3p1/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v3/", 0x7ffff48b31b0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/glibc-hwcaps/x86-64-v2/", 0x7ffff48b31b0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=15688, ...}) = 0
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff5fd37d000
mmap(0x7ff5fd37e000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7ff5fd37e000
mmap(0x7ff5fd37f000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7ff5fd37f000
mmap(0x7ff5fd380000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7ff5fd380000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/1g9vk97g19sdjqv4srcc4qw91bkb3zdf-dbus-1.14.10-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gwyr8gxfj0rm2hnvx47zlfy5xvlwsd05-readline-8.3p1/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\246\2\0\0\0\0\0"..., 832) = 832
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
fstat(3, {st_mode=S_IFREG|0555, st_size=2400760, ...}) = 0
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
mmap(NULL, 2133464, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff5fd000000
mmap(0x7ff5fd028000, 1568768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7ff5fd028000
mmap(0x7ff5fd1a7000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a7000) = 0x7ff5fd1a7000
mmap(0x7ff5fd1f6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f5000) = 0x7ff5fd1f6000
mmap(0x7ff5fd1fc000, 52696, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7ff5fd1fc000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7ff5fd37b000
openat(AT_FDCWD, "/nix/store/a882k482z9wppaw058j0acsd0m6xz0qi-systemd-minimal-258.2/lib/glibc-hwcaps/x86-64-v3/libsystemd.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/a882k482z9wppaw058j0acsd0m6xz0qi-systemd-minimal-258.2/lib/glibc-hwcaps/x86-64-v3/", 0x7ffff48b3170, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/a882k482z9wppaw058j0acsd0m6xz0qi-systemd-minimal-258.2/lib/glibc-hwcaps/x86-64-v2/libsystemd.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/a882k482z9wppaw058j0acsd0m6xz0qi-systemd-minimal-258.2/lib/glibc-hwcaps/x86-64-v2/", 0x7ffff48b3170, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/a882k482z9wppaw058j0acsd0m6xz0qi-systemd-minimal-258.2/lib/libsystemd.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=2334552, ...}) = 0
mmap(NULL, 2062664, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff5fce08000
mmap(0x7ff5fce2d000, 1413120, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x25000) = 0x7ff5fce2d000
mmap(0x7ff5fcf86000, 442368, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x17e000) = 0x7ff5fcf86000
mmap(0x7ff5fcff2000, 53248, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1e9000) = 0x7ff5fcff2000
mmap(0x7ff5fcfff000, 2376, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7ff5fcfff000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/qwm613va719a5ds2bvjapv0bv0w6a0xl-pcre2-10.46/lib/glibc-hwcaps/x86-64-v3/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qwm613va719a5ds2bvjapv0bv0w6a0xl-pcre2-10.46/lib/glibc-hwcaps/x86-64-v3/", 0x7ffff48b3150, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qwm613va719a5ds2bvjapv0bv0w6a0xl-pcre2-10.46/lib/glibc-hwcaps/x86-64-v2/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qwm613va719a5ds2bvjapv0bv0w6a0xl-pcre2-10.46/lib/glibc-hwcaps/x86-64-v2/", 0x7ffff48b3150, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qwm613va719a5ds2bvjapv0bv0w6a0xl-pcre2-10.46/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=726392, ...}) = 0
mmap(NULL, 709160, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff5fd2cd000
mmap(0x7ff5fd2d0000, 516096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7ff5fd2d0000
mmap(0x7ff5fd34e000, 176128, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x81000) = 0x7ff5fd34e000
mmap(0x7ff5fd379000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xab000) = 0x7ff5fd379000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/kpi3v5fl8hlgy5lagjvn6ayq78mla49k-ncurses-6.5/lib/glibc-hwcaps/x86-64-v3/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kpi3v5fl8hlgy5lagjvn6ayq78mla49k-ncurses-6.5/lib/glibc-hwcaps/x86-64-v3/", 0x7ffff48b3130, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kpi3v5fl8hlgy5lagjvn6ayq78mla49k-ncurses-6.5/lib/glibc-hwcaps/x86-64-v2/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kpi3v5fl8hlgy5lagjvn6ayq78mla49k-ncurses-6.5/lib/glibc-hwcaps/x86-64-v2/", 0x7ffff48b3130, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kpi3v5fl8hlgy5lagjvn6ayq78mla49k-ncurses-6.5/lib/libncursesw.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=546744, ...}) = 0
mmap(NULL, 507064, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff5fd251000
mmap(0x7ff5fd268000, 294912, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x17000) = 0x7ff5fd268000
mmap(0x7ff5fd2b0000, 94208, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5f000) = 0x7ff5fd2b0000
mmap(0x7ff5fd2c7000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x75000) = 0x7ff5fd2c7000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rjjlb7gxmw0pqr8vydn4kl9hf2fag68d-libcap-2.77-lib/lib/glibc-hwcaps/x86-64-v3/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/rjjlb7gxmw0pqr8vydn4kl9hf2fag68d-libcap-2.77-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffff48b30f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rjjlb7gxmw0pqr8vydn4kl9hf2fag68d-libcap-2.77-lib/lib/glibc-hwcaps/x86-64-v2/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/rjjlb7gxmw0pqr8vydn4kl9hf2fag68d-libcap-2.77-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffff48b30f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rjjlb7gxmw0pqr8vydn4kl9hf2fag68d-libcap-2.77-lib/lib/libcap.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\300\200\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=52704, ...}) = 0
mmap(NULL, 49224, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff5fd244000
mmap(0x7ff5fd247000, 24576, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7ff5fd247000
mmap(0x7ff5fd24d000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9000) = 0x7ff5fd24d000
mmap(0x7ff5fd24f000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa000) = 0x7ff5fd24f000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rjjlb7gxmw0pqr8vydn4kl9hf2fag68d-libcap-2.77-lib/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1029504, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7ff5fd242000
mmap(NULL, 946200, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7ff5fcd20000
mmap(0x7ff5fcd30000, 507904, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x10000) = 0x7ff5fcd30000
mmap(0x7ff5fcdac000, 368640, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8c000) = 0x7ff5fcdac000
mmap(0x7ff5fce06000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xe5000) = 0x7ff5fce06000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7ff5fd240000
arch_prctl(ARCH_SET_FS, 0x7ff5fd240e80) = 0
set_tid_address(0x7ff5fd241150)         = 27553
set_robust_list(0x7ff5fd241160, 24)     = 0
rseq(0x7ff5fd2417a0, 0x20, 0, 0x53053053) = 0
mprotect(0x7ff5fd1f6000, 16384, PROT_READ) = 0
mprotect(0x7ff5fce06000, 4096, PROT_READ) = 0
mprotect(0x7ff5fd24f000, 4096, PROT_READ) = 0
mprotect(0x7ff5fd2c7000, 20480, PROT_READ) = 0
mprotect(0x7ff5fd379000, 4096, PROT_READ) = 0
mprotect(0x7ff5fcff2000, 49152, PROT_READ) = 0
mprotect(0x7ff5fd380000, 4096, PROT_READ) = 0
mprotect(0x7ff5fd3d8000, 12288, PROT_READ) = 0
mprotect(0x7ff5fd540000, 4096, PROT_READ) = 0
mprotect(0x7ff5fd599000, 8192, PROT_READ) = 0
mprotect(0x55844c4b9000, 8192, PROT_READ) = 0
mprotect(0x7ff5fd5d9000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
prctl(PR_CAPBSET_READ, CAP_MAC_OVERRIDE) = 1
prctl(PR_CAPBSET_READ, 0x30 /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, CAP_CHECKPOINT_RESTORE) = 1
prctl(PR_CAPBSET_READ, 0x2c /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, 0x2a /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, 0x29 /* CAP_??? */) = -1 EINVAL (Invalid argument)
getrandom("\x94\xf9\x80\xf8\x0a\x46\xcb\x76", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x558455635000
brk(0x558455656000)                     = 0x558455656000
getresuid([1001], [1001], [1001])       = 0
getresgid([100], [100], [100])          = 0
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC, 0) = 3
connect(3, {sa_family=AF_UNIX, sun_path="/run/dbus/system_bus_socket"}, 29) = 0
fcntl(3, F_GETFL)                       = 0x2 (flags O_RDWR)
fcntl(3, F_SETFL, O_RDWR|O_NONBLOCK)    = 0
geteuid()                               = 1001
getsockname(3, {sa_family=AF_UNIX}, [128 => 2]) = 0
poll([{fd=3, events=POLLOUT}], 1, 0)    = 1 ([{fd=3, revents=POLLOUT}])
sendto(3, "\0", 1, MSG_NOSIGNAL, NULL, 0) = 1
sendto(3, "AUTH EXTERNAL 31303031\r\n", 24, MSG_NOSIGNAL, NULL, 0) = 24
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
read(3, "OK d0e22f884277a5f2ae88f5ad697b2"..., 2048) = 37
poll([{fd=3, events=POLLOUT}], 1, -1)   = 1 ([{fd=3, revents=POLLOUT}])
sendto(3, "NEGOTIATE_UNIX_FD\r\n", 19, MSG_NOSIGNAL, NULL, 0) = 19
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
read(3, "AGREE_UNIX_FD\r\n", 2048)      = 15
poll([{fd=3, events=POLLOUT}], 1, -1)   = 1 ([{fd=3, revents=POLLOUT}])
sendto(3, "BEGIN\r\n", 7, MSG_NOSIGNAL, NULL, 0) = 7
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
sendmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\1\0\1\0\0\0\0\1\0\0\0n\0\0\0\1\1o\0\25\0\0\0/org/fre"..., iov_len=128}, {iov_base="", iov_len=0}], msg_iovlen=2, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 128
poll([{fd=3, events=POLLIN}], 1, 25000) = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\2\1\1\n\0\0\0\1\0\0\0=\0\0\0\6\1s\0\5\0\0\0:1.78\0\0\0"..., iov_len=2048}], msg_iovlen=1, msg_controllen=0, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 260
recvmsg(3, {msg_namelen=0}, MSG_CMSG_CLOEXEC) = -1 EAGAIN (Resource temporarily unavailable)
fstat(3, {st_mode=S_IFSOCK|0777, st_size=0, ...}) = 0
fcntl(3, F_GETFL)                       = 0x802 (flags O_RDWR|O_NONBLOCK)
futex(0x7ff5fd541f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
eventfd2(0, EFD_CLOEXEC|EFD_NONBLOCK)   = 4
futex(0x7ff5fd541f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
write(4, "\1\0\0\0\0\0\0\0", 8)         = 8
futex(0x7ff5fd542240, FUTEX_WAKE_PRIVATE, 2147483647) = 0
getpid()                                = 27553
gettid()                                = 27553
fstat(0, {st_mode=S_IFCHR|0620, st_rdev=makedev(0x88, 0x1), ...}) = 0
fcntl(0, F_GETFL)                       = 0x2 (flags O_RDWR)
write(4, "\1\0\0\0\0\0\0\0", 8)         = 8
sendmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\1\0\1\0\0\0\0\2\0\0\0\\\0\0\0\1\1o\0\1\0\0\0/\0\0\0\0\0\0\0"..., iov_len=112}, {iov_base="", iov_len=0}], msg_iovlen=2, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 112
sendmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\1\0\1\0\0\0\0\3\0\0\0_\0\0\0\1\1o\0\1\0\0\0/\0\0\0\0\0\0\0"..., iov_len=112}, {iov_base="", iov_len=0}], msg_iovlen=2, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 112
sendmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\1\0\1\0\0\0\0\4\0\0\0Y\0\0\0\1\1o\0\1\0\0\0/\0\0\0\0\0\0\0"..., iov_len=112}, {iov_base="", iov_len=0}], msg_iovlen=2, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 112
sendmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\1\0\1\0\0\0\0\5\0\0\0`\0\0\0\1\1o\0\1\0\0\0/\0\0\0\0\0\0\0"..., iov_len=112}, {iov_base="", iov_len=0}], msg_iovlen=2, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 112
sendmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\1\0\0012\0\0\0\6\0\0\0\177\0\0\0\1\1o\0\25\0\0\0/org/fre"..., iov_len=144}, {iov_base="-\0\0\0type='signal',interface='net"..., iov_len=50}], msg_iovlen=2, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 194
poll([{fd=3, events=POLLIN}], 1, 25000) = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\2\1\1\0\0\0\0\3\0\0\0005\0\0\0\6\1s\0\5\0\0\0:1.78\0\0\0"..., iov_len=2048}], msg_iovlen=1, msg_controllen=0, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 240
recvmsg(3, {msg_namelen=0}, MSG_CMSG_CLOEXEC) = -1 EAGAIN (Resource temporarily unavailable)
sendmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\1\0\0016\0\0\0\7\0\0\0\177\0\0\0\1\1o\0\25\0\0\0/org/fre"..., iov_len=144}, {iov_base="1\0\0\0type='signal',interface='net"..., iov_len=54}], msg_iovlen=2, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 198
poll([{fd=3, events=POLLIN}], 1, 25000) = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\2\1\18\21\0\0\231\0\0\0005\0\0\0\6\1s\0\5\0\0\0:1.78\0\0\0"..., iov_len=2048}], msg_iovlen=1, msg_controllen=0, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 2048
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\0\0\0\0\0\0\0\0\22\0\0\0IPv6.Configuration\0\5"..., iov_len=2048}], msg_iovlen=1, msg_controllen=0, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 2048
poll([{fd=3, events=POLLIN}], 1, 24999) = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="od\0\1s\0\0\0\4\0\0\0auto\0\0\0\0\0\0\0\0\7\0\0\0Priv"..., iov_len=2048}], msg_iovlen=1, msg_controllen=0, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 804
recvmsg(3, {msg_namelen=0}, MSG_CMSG_CLOEXEC) = -1 EAGAIN (Resource temporarily unavailable)
ioctl(0, TIOCGWINSZ, {ws_row=33, ws_col=212, ws_xpixel=3816, ws_ypixel=1221}) = 0
ioctl(1, TCGETS, {c_iflag=IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
newfstatat(AT_FDCWD, "/home/user/.terminfo", 0x5584556422c0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/user/.nix-profile/share/terminfo", {st_mode=S_IFDIR|0555, st_size=2, ...}, 0) = 0
newfstatat(AT_FDCWD, "/nix/profile/share/terminfo", 0x558455642350, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/user/.local/state/nix/profile/share/terminfo", {st_mode=S_IFDIR|0555, st_size=2, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/profiles/per-user/user/share/terminfo", {st_mode=S_IFDIR|0555, st_size=0, ...}, 0) = 0
newfstatat(AT_FDCWD, "/nix/var/nix/profiles/default/share/terminfo", 0x5584556423e0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/run/current-system/sw/share/terminfo", {st_mode=S_IFDIR|0555, st_size=84, ...}, 0) = 0
newfstatat(AT_FDCWD, "/nix/store/kpi3v5fl8hlgy5lagjvn6ayq78mla49k-ncurses-6.5/share/terminfo", {st_mode=S_IFDIR|0555, st_size=84, ...}, 0) = 0
access("/home/user/.nix-profile/share/terminfo/t/tmux-256color", R_OK) = -1 ENOENT (No such file or directory)
access("/etc/profiles/per-user/user/share/terminfo/t/tmux-256color", R_OK) = -1 ENOENT (No such file or directory)
access("/run/current-system/sw/share/terminfo/t/tmux-256color", R_OK) = 0
openat(AT_FDCWD, "/run/current-system/sw/share/terminfo/t/tmux-256color", O_RDONLY) = 5
fstat(5, {st_mode=S_IFREG|0444, st_size=3458, ...}) = 0
read(5, "\36\2#\0+\0\17\0i\1\26\5tmux-256color|tmux w"..., 32768) = 3458
read(5, "", 28672)                      = 0
close(5)                                = 0
ioctl(1, TCGETS, {c_iflag=IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
ioctl(1, TCGETS, {c_iflag=IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
ioctl(1, TCGETS, {c_iflag=IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
ioctl(1, TCGETS, {c_iflag=IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
ioctl(1, TIOCGWINSZ, {ws_row=33, ws_col=212, ws_xpixel=3816, ws_ypixel=1221}) = 0
brk(0x558455677000)                     = 0x558455677000
ioctl(0, TIOCGWINSZ, {ws_row=33, ws_col=212, ws_xpixel=3816, ws_ypixel=1221}) = 0
ioctl(0, TIOCSWINSZ, {ws_row=33, ws_col=212, ws_xpixel=3816, ws_ypixel=1221}) = 0
ioctl(0, TCGETS, {c_iflag=IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
openat(AT_FDCWD, "/nix/store/64zw8gswdqli6d5jcklisic0f3xgjjdd-glibc-locales-2.40-66/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 5
fstat(5, {st_mode=S_IFREG|0444, st_size=232322976, ...}) = 0
mmap(NULL, 232322976, PROT_READ, MAP_PRIVATE, 5, 0) = 0x7ff5eee00000
close(5)                                = 0
openat(AT_FDCWD, "/home/user/.inputrc", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/inputrc", O_RDONLY) = 5
fstat(5, {st_mode=S_IFREG|0444, st_size=704, ...}) = 0
read(5, "# inputrc borrowed from CentOS ("..., 704) = 704
close(5)                                = 0
brk(0x558455698000)                     = 0x558455698000
ioctl(0, TIOCGWINSZ, {ws_row=33, ws_col=212, ws_xpixel=3816, ws_ypixel=1221}) = 0
ioctl(0, TIOCSWINSZ, {ws_row=33, ws_col=212, ws_xpixel=3816, ws_ypixel=1221}) = 0
ioctl(0, TCGETS, {c_iflag=IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
ioctl(0, TCSETSW, {c_iflag=IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD, c_lflag=ISIG|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
fstat(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(0x88, 0x1), ...}) = 0
write(1, "\33[?2004h", 8)               = 8
openat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/gconv/gconv-modules.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/gconv/gconv-modules", O_RDONLY|O_CLOEXEC) = 5
fstat(5, {st_mode=S_IFREG|0444, st_size=3916, ...}) = 0
read(5, "# GNU libc iconv configuration.\n"..., 4096) = 3916
read(5, "", 4096)                       = 0
close(5)                                = 0
openat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/gconv/gconv-modules.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 5
fstat(5, {st_mode=S_IFDIR|0555, st_size=48, ...}) = 0
getdents64(5, 0x5584556803b0 /* 3 entries */, 32768) = 96
openat(AT_FDCWD, "/nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/gconv/gconv-modules.d/gconv-modules-extra.conf", O_RDONLY|O_CLOEXEC) = 6
fstat(6, {st_mode=S_IFREG|0444, st_size=53974, ...}) = 0
read(6, "# GNU libc iconv configuration.\n"..., 4096) = 4096
read(6, "B1002//\tJUS_I.B1.002//\nmodule\tJU"..., 4096) = 4096
read(6, "59-5//\nalias\tISO_8859-5//\t\tISO-8"..., 4096) = 4096
read(6, "59-16//\t\tINTERNAL\t\tISO8859-16\t1\n"..., 4096) = 4096
read(6, "-SE-A\t1\nmodule\tINTERNAL\t\tEBCDIC-"..., 4096) = 4096
read(6, "97\t\t1\n\n#\tfrom\t\t\tto\t\t\tmodule\t\tcos"..., 4096) = 4096
brk(0x5584556b9000)                     = 0x5584556b9000
read(6, "1\n\n#\tfrom\t\t\tto\t\t\tmodule\t\tcost\nal"..., 4096) = 4096
read(6, "6//\t\tIBM1046//\nalias\tCP1046//\t\tI"..., 4096) = 4096
read(6, "\tto\t\t\tmodule\t\tcost\nalias\tRUSCII/"..., 4096) = 4096
read(6, "03//\nmodule\tCSN_369103//\t\tINTERN"..., 4096) = 4096
read(6, "\tmodule\t\tcost\nalias\tISO-IR-8-1//"..., 4096) = 4096
read(6, "IBM1156\t\t1\n\n#\tfrom\t\t\tto\t\t\tmodule"..., 4096) = 4096
read(6, "\t\tIBM1166//\nalias\tCP1166//\t\tIBM1"..., 4096) = 4096
read(6, "alias\tROMAN9//\t\tHP-ROMAN9//\nalia"..., 4096) = 726
read(6, "", 4096)                       = 0
close(6)                                = 0
getdents64(5, 0x5584556803b0 /* 0 entries */, 32768) = 0
close(5)                                = 0
futex(0x7ff5fd1fb72c, FUTEX_WAKE_PRIVATE, 2147483647) = 0
write(1, "connmanctl> ", 12connmanctl> )            = 12
ppoll([{fd=0, events=POLLIN}, {fd=3, events=POLLIN}, {fd=4, events=POLLIN}], 3, {tv_sec=0, tv_nsec=0}, NULL, 8) = 1 ([{fd=4, revents=POLLIN}], left {tv_sec=0, tv_nsec=0})
read(4, "\2\0\0\0\0\0\0\0", 8)          = 8
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
+++ killed by SIGSEGV (core dumped) +++
zsh: segmentation fault (core dumped)  strace ./result/bin/connmanctl
```
