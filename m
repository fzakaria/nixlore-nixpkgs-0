From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils: invalid argument error when mounting erofs image
Date: Fri, 27 Feb 2026 22:35:22 +0000
Message-ID: <494653.c3975553185@nixpkgs.nixlore.dev>
In-Reply-To: <494653@nixpkgs.nixlore.dev>
References: <494653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494653#issuecomment-3975553185
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's your exact kernel?

Linux 6.18.13

> the output of zgrep EROFS /proc/config.gz
```
CONFIG_EROFS_FS=m
# CONFIG_EROFS_FS_DEBUG is not set
CONFIG_EROFS_FS_XATTR=y
CONFIG_EROFS_FS_POSIX_ACL=y
CONFIG_EROFS_FS_SECURITY=y
CONFIG_EROFS_FS_BACKED_BY_FILE=y
CONFIG_EROFS_FS_ZIP=y
# CONFIG_EROFS_FS_ZIP_LZMA is not set
# CONFIG_EROFS_FS_ZIP_DEFLATE is not set
# CONFIG_EROFS_FS_ZIP_ZSTD is not set
# CONFIG_EROFS_FS_ZIP_ACCEL is not set
# CONFIG_EROFS_FS_ONDEMAND is not set
# CONFIG_EROFS_FS_PCPU_KTHREAD is not set
```
> also strace mount -t erofs foo.erofs.img /mnt is helpful to find where -EINVAL is returned

strace mount -t erofs foo.erofs.img /mnt
```
execve("/run/wrappers/bin/mount", ["mount", "-t", "erofs", "foo.erofs.img", "/mnt"], 0x7fff41fe6090 /* 39 vars */) = 0
arch_prctl(ARCH_SET_FS, 0x410298)       = 0
set_tid_address(0x4103d0)               = 927
getxattr("/proc/self/exe", "security.capability", 0x7fffee476370, 24) = -1 ENODATA (No data available)
execve("/nix/store/ilk5qzvkadnj7lx58hfinfvl7jmhriq6-util-linux-2.41.3-bin/bin/mount", ["/nix/store/ilk5qzvkadnj7lx58hfin"..., "-t", "erofs", "foo.erofs.img", "/mnt"], 0x7fffee476458 /* 38 vars */) = 0
brk(NULL)                               = 0x562e1e918000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f3a40f41000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v3/libmount.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v3/", 0x7ffcad706ad0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v2/libmount.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/glibc-hwcaps/x86-64-v2/", 0x7ffcad706ad0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libmount.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=573064, ...}) = 0
mmap(NULL, 504432, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f3a40ec5000
mmap(0x7f3a40ed3000, 344064, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xe000) = 0x7f3a40ed3000
mmap(0x7f3a40f27000, 90112, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x62000) = 0x7f3a40f27000
mmap(0x7f3a40f3d000, 16384, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x78000) = 0x7f3a40f3d000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libblkid.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=456984, ...}) = 0
mmap(NULL, 402304, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f3a40e62000
mmap(0x7f3a40e6c000, 266240, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa000) = 0x7f3a40e6c000
mmap(0x7f3a40ead000, 69632, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4b000) = 0x7f3a40ead000
mmap(0x7f3a40ebe000, 28672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5c000) = 0x7f3a40ebe000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v3/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v3/", 0x7ffcad706a90, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/glibc-hwcaps/x86-64-v2/", 0x7ffcad706a90, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0@\264\2\0\0\0\0\0"..., 832) = 832
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
fstat(3, {st_mode=S_IFREG|0555, st_size=2413096, ...}) = 0
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 840, 64) = 840
mmap(NULL, 2141776, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f3a40c57000
mmap(0x7f3a40c7f000, 1576960, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f3a40c7f000
mmap(0x7f3a40e00000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a9000) = 0x7f3a40e00000
mmap(0x7f3a40e4f000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1f7000) = 0x7f3a40e4f000
mmap(0x7f3a40e55000, 52816, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f3a40e55000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f3a40c55000
arch_prctl(ARCH_SET_FS, 0x7f3a40c56100) = 0
set_tid_address(0x7f3a40c563d0)         = 927
set_robust_list(0x7f3a40c563e0, 24)     = 0
rseq(0x7f3a40c56040, 0x20, 0, 0x53053053) = 0
mprotect(0x7f3a40e4f000, 16384, PROT_READ) = 0
mprotect(0x7f3a40ebe000, 24576, PROT_READ) = 0
mprotect(0x7f3a40f3d000, 12288, PROT_READ) = 0
mprotect(0x562de881f000, 4096, PROT_READ) = 0
mprotect(0x7f3a40f82000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
getrandom("\x25\x52\xa8\xc5\xd1\x53\xc3\x79", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x562e1e918000
brk(0x562e1e939000)                     = 0x562e1e939000
openat(AT_FDCWD, "/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=3063024, ...}) = 0
mmap(NULL, 3063024, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7f3a40969000
close(3)                                = 0
getuid()                                = 0
geteuid()                               = 0
getcwd("/root", 1024)                   = 6
readlink("/root/foo.erofs.img", 0x7ffcad7060f0, 1023) = -1 EINVAL (Invalid argument)
newfstatat(AT_FDCWD, "/root/foo.erofs.img", {st_mode=S_IFREG|0644, st_size=4096, ...}, 0) = 0
readlink("/mnt", 0x7ffcad706160, 1023)  = -1 EINVAL (Invalid argument)
statx(AT_FDCWD, "/run/wrappers/bin/mount.erofs", AT_STATX_DONT_SYNC|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE|STATX_INO, 0x7ffcad705370) = -1 ENOENT (No such file or directory)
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
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7f3a40c563d0) = 928
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
wait4(928Failed to mount erofs: [Error 22] Invalid argument
, [{WIFEXITED(s) && WEXITSTATUS(s) == 1}], 0, NULL) = 928
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=928, si_uid=0, si_status=1, si_utime=0, si_stime=0} ---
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
> I'm not able to reproduce on nixos-unstable with the nixos stock 6.18 kernel.

Interesting, I tried on another machine running Linux 6.18.10 with identical kernel configuration and there it works.

@hsiangkao The patch you provided does not fix unfortunately. The strace output gets much longer but it also fails with -EINVAL ultimately.
