From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils: invalid argument error when mounting erofs image
Date: Sat, 28 Feb 2026 21:41:51 +0000
Message-ID: <494653.c3977972443@nixpkgs.nixlore.dev>
In-Reply-To: <494653@nixpkgs.nixlore.dev>
References: <494653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494653#issuecomment-3977972443
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, thanks for the guidance
```
[pid   959] mount("/root/foo.erofs.img", "/mnt", 0x55a621326143, MS_RDONLY|MS_NOSUID|MS_NODEV|MS_NOEXEC|MS_SYNCHRONOUS|MS_REMOUNT|MS_MANDLOCK|MS_DIRSYNC|MS_NOSYMFOLLOW|MS_NOATIME|MS_NODIRATIME|MS_BIND|MS_MOVE|MS_REC|MS_SILENT|MS_POSIXACL|MS_UNBINDABLE|MS_PRIVATE|MS_SLAVE|MS_SHARED|MS_RELATIME|MS_KERNMOUNT|MS_I_VERSION|MS_STRICTATIME|MS_LAZYTIME|MS_SUBMOUNT|MS_NOREMOTELOCK|MS_NOSEC|MS_BORN|MS_ACTIVE|MS_NOUSER|0x200, NULL) = -1 EINVAL (Invalid argument)
```
Full output
```
execve("/run/wrappers/bin/mount", ["mount", "-t", "erofs", "foo.erofs.img", "/mnt"], 0x7ffc2cfb0128 /* 39 vars */) = 0
arch_prctl(ARCH_SET_FS, 0x410298)       = 0
set_tid_address(0x4103d0)               = 936
getxattr("/proc/self/exe", "security.capability", 0x7ffe16a1a330, 24) = -1 ENODATA (No data available)
execve("/nix/store/ilk5qzvkadnj7lx58hfinfvl7jmhriq6-util-linux-2.41.3-bin/bin/mount", ["/nix/store/ilk5qzvkadnj7lx58hfin"..., "-t", "erofs", "foo.erofs.img", "/mnt"], 0x7ffe16a1a418 /* 38 vars */) = 0
brk(NULL)                               = 0x557ef17e3000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f74be02a000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v3/libmount.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd8b75a190, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v2/libmount.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd8b75a190, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libmount.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=573064, ...}) = 0
mmap(NULL, 504432, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f74bdfae000
mmap(0x7f74bdfbc000, 344064, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xe000) = 0x7f74bdfbc000
mmap(0x7f74be010000, 90112, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x62000) = 0x7f74be010000
mmap(0x7f74be026000, 16384, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x78000) = 0x7f74be026000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libblkid.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=456984, ...}) = 0
mmap(NULL, 402304, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f74bdf4b000
mmap(0x7f74bdf55000, 266240, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa000) = 0x7f74bdf55000
mmap(0x7f74bdf96000, 69632, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4b000) = 0x7f74bdf96000
mmap(0x7f74bdfa7000, 28672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5c000) = 0x7f74bdfa7000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v3/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v3/", 0x7ffd8b75a150, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v2/", 0x7ffd8b75a150, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0@\264\2\0\0\0\0\0"..., 832) = 832
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
fstat(3, {st_mode=S_IFREG|0555, st_size=2413096, ...}) = 0
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
mmap(NULL, 2141776, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f74bdd40000
mmap(0x7f74bdd68000, 1576960, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f74bdd68000
mmap(0x7f74bdee9000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a9000) = 0x7f74bdee9000
mmap(0x7f74bdf38000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f7000) = 0x7f74bdf38000
mmap(0x7f74bdf3e000, 52816, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f74bdf3e000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f74bdd3e000
arch_prctl(ARCH_SET_FS, 0x7f74bdd3f100) = 0
set_tid_address(0x7f74bdd3f3d0)         = 936
set_robust_list(0x7f74bdd3f3e0, 24)     = 0
rseq(0x7f74bdd3f040, 0x20, 0, 0x53053053) = 0
mprotect(0x7f74bdf38000, 16384, PROT_READ) = 0
mprotect(0x7f74bdfa7000, 24576, PROT_READ) = 0
mprotect(0x7f74be026000, 12288, PROT_READ) = 0
mprotect(0x557ee5057000, 4096, PROT_READ) = 0
mprotect(0x7f74be06b000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
getrandom("\xa4\x18\x0b\x99\x34\x5f\x17\xe9", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x557ef17e3000
brk(0x557ef1804000)                     = 0x557ef1804000
openat(AT_FDCWD, "/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=3063024, ...}) = 0
mmap(NULL, 3063024, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7f74bda52000
close(3)                                = 0
getuid()                                = 0
geteuid()                               = 0
getcwd("/root", 1024)                   = 6
readlink("/root/foo.erofs.img", 0x7ffd8b7597b0, 1023) = -1 EINVAL (Invalid argument)
newfstatat(AT_FDCWD, "/root/foo.erofs.img", {st_mode=S_IFREG|0644, st_size=4096, ...}, 0) = 0
readlink("/mnt", 0x7ffd8b759820, 1023)  = -1 EINVAL (Invalid argument)
statx(AT_FDCWD, "/run/wrappers/bin/mount.erofs", AT_STATX_DONT_SYNC|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE|STATX_INO, 0x7ffd8b758a30) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/run/current-system/sw/bin/mount.erofs", AT_STATX_DONT_SYNC|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE|STATX_INO, {stx_mask=STATX_BASIC_STATS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0555, stx_size=106760, ...}) = 0
fsopen(NULL, FSOPEN_CLOEXEC)            = -1 EFAULT (Bad address)
getuid()                                = 0
geteuid()                               = 0
getgid()                                = 0
getegid()                               = 0
prctl(PR_GET_DUMPABLE)                  = 1 (SUID_DUMP_USER)
newfstatat(AT_FDCWD, "/run/mount/utab", {st_mode=S_IFREG|0644, st_size=217, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/run/mount/utab", {st_mode=S_IFREG|0644, st_size=217, ...}, 0) = 0
geteuid()                               = 0
getegid()                               = 0
getuid()                                = 0
getgid()                                = 0
access("/run/mount/utab", R_OK|W_OK)    = 0
rt_sigprocmask(SIG_BLOCK, ~[], [], 8)   = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLDstrace: Process 937 attached
 <unfinished ...>
[pid   937] set_robust_list(0x7f74bdd3f3e0, 24) = 0
[pid   937] rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
[pid   937] getgid( <unfinished ...>
[pid   936] <... clone resumed>, child_tidptr=0x7f74bdd3f3d0) = 937
[pid   936] rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
[pid   936] wait4(937 <unfinished ...>
[pid   937] <... getgid resumed>)       = 0
[pid   937] setgid(0)                   = 0
[pid   937] getuid()                    = 0
[pid   937] setuid(0)                   = 0
[pid   937] execve("/run/current-system/sw/bin/mount.erofs", ["/run/current-system/sw/bin/mount"..., "/root/foo.erofs.img", "/mnt", "-o", "rw"], 0x7ffd8b75b118 /* 35 vars */) = 0
[pid   937] brk(NULL)                   = 0x5619f13de000
[pid   937] mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f544c2b8000
[pid   937] access("/etc/ld-nix.so.preload", R_OK) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v3/libuuid.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7fffc4dc8580, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v2/libuuid.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7fffc4dc8580, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libuuid.so.1", O_RDONLY|O_CLOEXEC) = 3
[pid   937] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
[pid   937] fstat(3, {st_mode=S_IFREG|0555, st_size=40720, ...}) = 0
[pid   937] mmap(NULL, 36936, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f544c2ae000
[pid   937] mmap(0x7f544c2b0000, 20480, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f544c2b0000
[pid   937] mmap(0x7f544c2b5000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7000) = 0x7f544c2b5000
[pid   937] mmap(0x7f544c2b6000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7000) = 0x7f544c2b6000
[pid   937] close(3)                    = 0
[pid   937] openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/liblz4.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/glibc-hwcaps/x86-64-v3/liblz4.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/glibc-hwcaps/x86-64-v3/", 0x7fffc4dc8560, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/glibc-hwcaps/x86-64-v2/liblz4.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/glibc-hwcaps/x86-64-v2/", 0x7fffc4dc8560, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/liblz4.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/", {st_mode=S_IFDIR|0555, st_size=95, ...}, 0) = 0
[pid   937] openat(AT_FDCWD, "/nix/store/vkspvcawsrvpg92a0y8c4anc50g3fwx0-lz4-1.10.0-lib/lib/glibc-hwcaps/x86-64-v3/liblz4.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/vkspvcawsrvpg92a0y8c4anc50g3fwx0-lz4-1.10.0-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7fffc4dc8560, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/vkspvcawsrvpg92a0y8c4anc50g3fwx0-lz4-1.10.0-lib/lib/glibc-hwcaps/x86-64-v2/liblz4.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/vkspvcawsrvpg92a0y8c4anc50g3fwx0-lz4-1.10.0-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7fffc4dc8560, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/vkspvcawsrvpg92a0y8c4anc50g3fwx0-lz4-1.10.0-lib/lib/liblz4.so.1", O_RDONLY|O_CLOEXEC) = 3
[pid   937] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
[pid   937] fstat(3, {st_mode=S_IFREG|0555, st_size=261256, ...}) = 0
[pid   937] mmap(NULL, 253968, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f544c26f000
[pid   937] mmap(0x7f544c273000, 221184, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f544c273000
[pid   937] mmap(0x7f544c2a9000, 12288, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3a000) = 0x7f544c2a9000
[pid   937] mmap(0x7f544c2ac000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3c000) = 0x7f544c2ac000
[pid   937] close(3)                    = 0
[pid   937] openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/liblzma.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/liblzma.so.5", O_RDONLY|O_CLOEXEC) = 3
[pid   937] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
[pid   937] fstat(3, {st_mode=S_IFREG|0555, st_size=223824, ...}) = 0
[pid   937] mmap(NULL, 200920, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f544c23d000
[pid   937] mmap(0x7f544c241000, 135168, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f544c241000
[pid   937] mmap(0x7f544c262000, 45056, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x25000) = 0x7f544c262000
[pid   937] mmap(0x7f544c26d000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x30000) = 0x7f544c26d000
[pid   937] close(3)                    = 0
[pid   937] openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libdeflate.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/libdeflate.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/vkspvcawsrvpg92a0y8c4anc50g3fwx0-lz4-1.10.0-lib/lib/libdeflate.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/rfqh6wnf9p6rl44zkw0v6bffgy65fvrn-libdeflate-1.25/lib/glibc-hwcaps/x86-64-v3/libdeflate.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/rfqh6wnf9p6rl44zkw0v6bffgy65fvrn-libdeflate-1.25/lib/glibc-hwcaps/x86-64-v3/", 0x7fffc4dc8520, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/rfqh6wnf9p6rl44zkw0v6bffgy65fvrn-libdeflate-1.25/lib/glibc-hwcaps/x86-64-v2/libdeflate.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/rfqh6wnf9p6rl44zkw0v6bffgy65fvrn-libdeflate-1.25/lib/glibc-hwcaps/x86-64-v2/", 0x7fffc4dc8520, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/rfqh6wnf9p6rl44zkw0v6bffgy65fvrn-libdeflate-1.25/lib/libdeflate.so.0", O_RDONLY|O_CLOEXEC) = 3
[pid   937] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
[pid   937] fstat(3, {st_mode=S_IFREG|0555, st_size=101592, ...}) = 0
[pid   937] mmap(NULL, 98360, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f544c224000
[pid   937] mmap(0x7f544c225000, 69632, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f544c225000
[pid   937] mmap(0x7f544c236000, 20480, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x12000) = 0x7f544c236000
[pid   937] mmap(0x7f544c23b000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x16000) = 0x7f544c23b000
[pid   937] close(3)                    = 0
[pid   937] openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libzstd.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/libzstd.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/vkspvcawsrvpg92a0y8c4anc50g3fwx0-lz4-1.10.0-lib/lib/libzstd.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/rfqh6wnf9p6rl44zkw0v6bffgy65fvrn-libdeflate-1.25/lib/libzstd.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/m27kji8vcm9hn8jyn3dxixxkgbs6p0kp-zstd-1.5.7/lib/glibc-hwcaps/x86-64-v3/libzstd.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/m27kji8vcm9hn8jyn3dxixxkgbs6p0kp-zstd-1.5.7/lib/glibc-hwcaps/x86-64-v3/", 0x7fffc4dc8500, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/m27kji8vcm9hn8jyn3dxixxkgbs6p0kp-zstd-1.5.7/lib/glibc-hwcaps/x86-64-v2/libzstd.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/m27kji8vcm9hn8jyn3dxixxkgbs6p0kp-zstd-1.5.7/lib/glibc-hwcaps/x86-64-v2/", 0x7fffc4dc8500, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/m27kji8vcm9hn8jyn3dxixxkgbs6p0kp-zstd-1.5.7/lib/libzstd.so.1", O_RDONLY|O_CLOEXEC) = 3
[pid   937] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
[pid   937] fstat(3, {st_mode=S_IFREG|0555, st_size=905672, ...}) = 0
[pid   937] mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f544c222000
[pid   937] mmap(NULL, 868408, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f544c14d000
[pid   937] mmap(0x7f544c156000, 778240, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9000) = 0x7f544c156000
[pid   937] mmap(0x7f544c214000, 49152, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc7000) = 0x7f544c214000
[pid   937] mmap(0x7f544c220000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xd3000) = 0x7f544c220000
[pid   937] close(3)                    = 0
[pid   937] openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libxxhash.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/libxxhash.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/vkspvcawsrvpg92a0y8c4anc50g3fwx0-lz4-1.10.0-lib/lib/libxxhash.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/rfqh6wnf9p6rl44zkw0v6bffgy65fvrn-libdeflate-1.25/lib/libxxhash.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/m27kji8vcm9hn8jyn3dxixxkgbs6p0kp-zstd-1.5.7/lib/libxxhash.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/wz6zrlcl24d7xygzgp460f92icn8zlhj-xxHash-0.8.3/lib/glibc-hwcaps/x86-64-v3/libxxhash.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/wz6zrlcl24d7xygzgp460f92icn8zlhj-xxHash-0.8.3/lib/glibc-hwcaps/x86-64-v3/", 0x7fffc4dc84e0, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/wz6zrlcl24d7xygzgp460f92icn8zlhj-xxHash-0.8.3/lib/glibc-hwcaps/x86-64-v2/libxxhash.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/wz6zrlcl24d7xygzgp460f92icn8zlhj-xxHash-0.8.3/lib/glibc-hwcaps/x86-64-v2/", 0x7fffc4dc84e0, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/wz6zrlcl24d7xygzgp460f92icn8zlhj-xxHash-0.8.3/lib/libxxhash.so.0", O_RDONLY|O_CLOEXEC) = 3
[pid   937] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
[pid   937] fstat(3, {st_mode=S_IFREG|0555, st_size=71272, ...}) = 0
[pid   937] mmap(NULL, 69648, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f544c13b000
[pid   937] mmap(0x7f544c13d000, 53248, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f544c13d000
[pid   937] mmap(0x7f544c14a000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xf000) = 0x7f544c14a000
[pid   937] mmap(0x7f544c14b000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xf000) = 0x7f544c14b000
[pid   937] close(3)                    = 0
[pid   937] openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/vkspvcawsrvpg92a0y8c4anc50g3fwx0-lz4-1.10.0-lib/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/rfqh6wnf9p6rl44zkw0v6bffgy65fvrn-libdeflate-1.25/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/m27kji8vcm9hn8jyn3dxixxkgbs6p0kp-zstd-1.5.7/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/wz6zrlcl24d7xygzgp460f92icn8zlhj-xxHash-0.8.3/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v3/", 0x7fffc4dc84c0, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] newfstatat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v2/", 0x7fffc4dc84c0, 0) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = 3
[pid   937] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
[pid   937] fstat(3, {st_mode=S_IFREG|0555, st_size=16536, ...}) = 0
[pid   937] mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f544c136000
[pid   937] mmap(0x7f544c137000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f544c137000
[pid   937] mmap(0x7f544c138000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f544c138000
[pid   937] mmap(0x7f544c139000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f544c139000
[pid   937] close(3)                    = 0
[pid   937] openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/vkspvcawsrvpg92a0y8c4anc50g3fwx0-lz4-1.10.0-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/rfqh6wnf9p6rl44zkw0v6bffgy65fvrn-libdeflate-1.25/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/m27kji8vcm9hn8jyn3dxixxkgbs6p0kp-zstd-1.5.7/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/wz6zrlcl24d7xygzgp460f92icn8zlhj-xxHash-0.8.3/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   937] openat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
[pid   937] read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0@\264\2\0\0\0\0\0"..., 832) = 832
[pid   937] pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
[pid   937] fstat(3, {st_mode=S_IFREG|0555, st_size=2413096, ...}) = 0
[pid   937] pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
[pid   937] mmap(NULL, 2141776, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f544bf2b000
[pid   937] mmap(0x7f544bf53000, 1576960, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f544bf53000
[pid   937] mmap(0x7f544c0d4000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a9000) = 0x7f544c0d4000
[pid   937] mmap(0x7f544c123000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f7000) = 0x7f544c123000
[pid   937] mmap(0x7f544c129000, 52816, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f544c129000
[pid   937] close(3)                    = 0
[pid   937] mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f544bf29000
[pid   937] arch_prctl(ARCH_SET_FS, 0x7f544bf2a300) = 0
[pid   937] set_tid_address(0x7f544bf2a5d0) = 937
[pid   937] set_robust_list(0x7f544bf2a5e0, 24) = 0
[pid   937] rseq(0x7f544bf2a1e0, 0x20, 0, 0x53053053) = 0
[pid   937] mprotect(0x7f544c123000, 16384, PROT_READ) = 0
[pid   937] mprotect(0x7f544c139000, 4096, PROT_READ) = 0
[pid   937] mprotect(0x7f544c14b000, 4096, PROT_READ) = 0
[pid   937] mprotect(0x7f544c220000, 4096, PROT_READ) = 0
[pid   937] mprotect(0x7f544c23b000, 4096, PROT_READ) = 0
[pid   937] mprotect(0x7f544c26d000, 4096, PROT_READ) = 0
[pid   937] mprotect(0x7f544c2ac000, 4096, PROT_READ) = 0
[pid   937] mprotect(0x7f544c2b6000, 4096, PROT_READ) = 0
[pid   937] mprotect(0x5619e0073000, 4096, PROT_READ) = 0
[pid   937] mprotect(0x7f544c2f9000, 8192, PROT_READ) = 0
[pid   937] prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
[pid   937] getrandom("\x9c\xbe\x54\xca\xbc\x67\x9f\xed", 8, GRND_NONBLOCK) = 8
[pid   937] ioctl(1, TCGETS2, {c_iflag=ICRNL|IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|B38400<<IBSHIFT|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
[pid   937] brk(NULL)                   = 0x5619f13de000
[pid   937] brk(0x5619f13ff000)         = 0x5619f13ff000
[pid   937] mount("/root/foo.erofs.img", "/mnt", 0x5619e006c143, MS_RDONLY|MS_NOSUID|MS_NODEV|MS_NOEXEC|MS_SYNCHRONOUS|MS_REMOUNT|MS_MANDLOCK|MS_DIRSYNC|MS_NOSYMFOLLOW|MS_NOATIME|MS_NODIRATIME|MS_BIND|MS_MOVE|MS_REC|MS_SILENT|MS_POSIXACL|MS_UNBINDABLE|MS_PRIVATE|MS_SLAVE|MS_SHARED|MS_RELATIME|MS_KERNMOUNT|MS_I_VERSION|MS_STRICTATIME|MS_LAZYTIME|MS_SUBMOUNT|MS_NOREMOTELOCK|MS_NOSEC|MS_BORN|MS_ACTIVE|MS_NOUSER|0x200, NULL) = -1 EINVAL (Invalid argument)
[pid   937] write(2, "Failed to mount erofs: [Error 22"..., 51Failed to mount erofs: [Error 22] Invalid argument
) = 51
[pid   937] exit_group(1)               = ?
[pid   937] +++ exited with 1 +++
<... wait4 resumed>, [{WIFEXITED(s) && WEXITSTATUS(s) == 1}], 0, NULL) = 937
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=937, si_uid=0, si_status=1, si_utime=0, si_stime=0} ---
ioctl(2, TCGETS2, {c_iflag=ICRNL|IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|B38400<<IBSHIFT|CS8|CREAD, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, ...}) = 0
newfstatat(AT_FDCWD, "/run/systemd/systemd-units-load", {st_mode=S_IFREG|0444, st_size=0, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/fstab", {st_mode=S_IFREG|0444, st_size=458, ...}, 0) = 0
dup(1)                                  = 3
close(3)                                = 0
dup(2)                                  = 3
close(3)                                = 0
exit_group(1)                           = ?
+++ exited with 1 +++
```
