From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixseparatedebuginfod2: 2.0.0 -> 2.0.1
Date: Mon, 15 Jun 2026 03:14:03 +0000
Message-ID: <526141.c4704171365@nixpkgs.nixlore.dev>
In-Reply-To: <526141@nixpkgs.nixlore.dev>
References: <526141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526141#issuecomment-4704171365
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep!

##### Tested like so
Terminal 1 (Linux)
```
nix shell nixpkgs#{gdb,gnumake}
gdbserver :1338 $(command -v make)
```
Terminal 2 (macOS)
```
rm -rf ~/.cache/debuginfod_client
nixseparatedebuginfod2 --listen-address 127.0.0.1:1949 --substituter local: --substituter https://cache.nixos.org --expiration "1 day"
```
Terminal 3 (macOS)
GDB is built with [debuginfod-zig](https://github.com/pwndbg/debuginfod-zig)
```
socat ...
DEBUGINFOD_URLS="http://127.0.0.1:1949" gdb
(gdb) target extended-remote ...
...
(gdb) start
...
(gdb) list read
file: "../sysdeps/unix/sysv/linux/read.c", line number: 25, symbol: "__GI___libc_read"
Downloading source file /build/glibc-2.40/io/../sysdeps/unix/sysv/linux/read.c
⚠️ warning: 20   ../sysdeps/unix/sysv/linux/read.c: No such file or directory    file: "/nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/bits/unistd.h", line number: 32, symbol: "read"
27           __fortify_clang_warning_only_if_bos0_lt (__nbytes, __buf,
28                                                    "read called with bigger length than "
29                                                    "size of the destination buffer")
30
31      {
32        return __glibc_fortify (read, __nbytes, sizeof (char),
33                                __glibc_objsize0 (__buf),
34                                __fd, __buf, __nbytes);
35      }
36
```
