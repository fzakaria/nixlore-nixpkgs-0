From: "sigasigasiga" <sigasigasiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: broken keychain support
Date: Thu, 07 May 2026 12:19:17 +0000
Message-ID: <516899.c4397030811@nixpkgs.nixlore.dev>
In-Reply-To: <516899@nixpkgs.nixlore.dev>
References: <516899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516899#issuecomment-4397030811
X-GitHub-Login: sigasigasiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 thank you for you reply!

I tried running `strace -o strace.log copilot` but got nothing `libsecret`-related.
However, when I tried to also trace the syscalls in its child processes, I indeed found that it is unable to find `libsecret`:
```
70335 openat(AT_FDCWD, "/nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libsecret-1.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
70335 openat(AT_FDCWD, "/nix/store/xx0z77494lfxr8qjwpck246fry05n3nm-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/libsecret-1.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
70335 newfstatat(AT_FDCWD, "/nix/store/xx0z77494lfxr8qjwpck246fry05n3nm-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/", 0x7ffe7e1987b0, 0) = -1 ENOENT (No such file or directory)
70335 openat(AT_FDCWD, "/nix/store/xx0z77494lfxr8qjwpck246fry05n3nm-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/libsecret-1.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
70335 newfstatat(AT_FDCWD, "/nix/store/xx0z77494lfxr8qjwpck246fry05n3nm-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/", 0x7ffe7e1987b0, 0) = -1 ENOENT (No such file or directory)
70335 openat(AT_FDCWD, "/nix/store/xx0z77494lfxr8qjwpck246fry05n3nm-xgcc-15.2.0-libgcc/lib/libsecret-1.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
70335 newfstatat(AT_FDCWD, "/nix/store/xx0z77494lfxr8qjwpck246fry05n3nm-xgcc-15.2.0-libgcc/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
```
So it seems like our issues do have something in common indeed :)

---

However, when I try to force feed `libsecret`'s library path to `copilot` with `LD_LIBRARY_PATH`, the issue is still there :(
```
[regular@siga-zenbook:~/]$ nix-build -E 'with import <nixpkgs> {}; libsecret'
/nix/store/whg0adb5366lwb5z9xv2fwbc7qb3q9sk-libsecret-0.21.7

[regular@siga-zenbook:~/]$ LD_LIBRARY_PATH="/nix/store/whg0adb5366lwb5z9xv2fwbc7qb3q9sk-libsecret-0.21.7/lib" copilot
# after trying to login i still see that I don't have the keyring installed :(
```
Am I doing something wrong here?

Judging by the output of `LD_LIBRARY_PATH="/nix/store/whg0adb5366lwb5z9xv2fwbc7qb3q9sk-libsecret-0.21.7/lib" strace -f -o strace.log copilot` it indeed found `libsecret` but the error is still there nonetheless
```
72090 openat(AT_FDCWD, "/nix/store/whg0adb5366lwb5z9xv2fwbc7qb3q9sk-libsecret-0.21.7/lib/libsecret-1.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
72090 <... openat resumed>)             = 25
72090 read(25 <unfinished ...>
72090 <... read resumed>, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
72090 fstat(25 <unfinished ...>
72090 <... fstat resumed>, {st_mode=S_IFREG|0555, st_size=492608, ...}) = 0
72090 mmap(NULL, 398144, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 25, 0 <unfinished ...>
72090 <... mmap resumed>)               = 0x75621073e000
72090 mmap(0x756210753000, 208896, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 25, 0x15000 <unfinished ...>
72090 <... mmap resumed>)               = 0x756210753000
72090 mmap(0x756210786000, 81920, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 25, 0x48000 <unfinished ...>
72090 <... mmap resumed>)               = 0x756210786000
72090 mmap(0x75621079a000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 25, 0x5b000) = 0x75621079a000
72090 close(25 <unfinished ...>
72090 <... close resumed>)              = 0
```
