From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixseparatedebuginfod2: use system zstd
Date: Thu, 29 Oct 2026 17:51:50 +0000
Message-ID: <580579.c6504250960@nixpkgs.nixlore.dev>
In-Reply-To: <580579@nixpkgs.nixlore.dev>
References: <580579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580579#issuecomment-6504250960
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on `aarch64-darwin` with GDB built using [debuginfod-zig](https://github.com/pwndbg/debuginfod-zig).

##### Tested like so (see also https://github.com/NixOS/nixpkgs/pull/526141)
Terminal 1 (Linux)
```
nix shell nixpkgs#{gdb,gnumake}
gdbserver :1338 $(command -v make)
```
Terminal 2 (macOS)
```
rm -rf ~/.cache/debuginfod_client
nixpkgs-review pr 580579
nixseparatedebuginfod2 --listen-address 127.0.0.1:1949 --substituter local: --substituter https://cache.nixos.org --expiration "1 day"
```
Terminal 3 (macOS)
```
ssh -L 1338:localhost:1338 ...
DEBUGINFOD_URLS="http://127.0.0.1:1949" gdb
(gdb) target extended-remote localhost:1338
...
(gdb) start
...
(gdb) list read
file: "../sysdeps/unix/sysv/linux/read.c", line number: 26, symbol: "__GI___libc_read"
Downloading source file /build/glibc-2.42/io/../sysdeps/unix/sysv/linux/read.c
⚠️ warning: Source file is more recent than executable.                          21
22      /* Read NBYTES into BUF from FD.  Return the number read or -1.  */
23      ssize_t
24      __libc_read (int fd, void *buf, size_t nbytes)
25      {
26        return SYSCALL_CANCEL (read, fd, buf, nbytes);
27      }
28      libc_hidden_def (__libc_read)
29
30      libc_hidden_def (__read)
file: "/nix/store/6rgkfqr5mcjr39irv7wlbhfih2r5s2nl-glibc-2.42-84-dev/include/bits/unistd.h", line number: 32, symbol: "read"
⚠️ warning: 27   /nix/store/6rgkfqr5mcjr39irv7wlbhfih2r5s2nl-glibc-2.42-84-dev/include/bits/unistd.h: No such file or directory
```
