From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: connman: Segmentation fault when running `connmanctl` interactively
Date: Thu, 29 Jan 2026 16:01:59 +0000
Message-ID: <480215.c3818614711@nixpkgs.nixlore.dev>
In-Reply-To: <480215@nixpkgs.nixlore.dev>
References: <480215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480215#issuecomment-3818614711
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `systemd-coredump` (`journalctl -b0 -u 'systemd-coredump*'`)

```
Process 254382 (connmanctl) of user 1000 dumped core.

                                                Module /nix/store/sd1y0r035xrc23csqkc55b7qrfayqw3h-connman-1.43/bin/connmanctl without build-id.
                                                Module libcap.so.2 without build-id.
                                                Module libncursesw.so.6 without build-id.
                                                Module libpcre2-8.so.0 without build-id.
                                                Module libreadline.so.8 without build-id.
                                                Stack trace of thread 254382:
                                                #0  0x00007f478bdf4cc5 update_line (libreadline.so.8 + 0x32cc5)
                                                #1  0x00007f478bdf7c8c rl_redisplay (libreadline.so.8 + 0x35c8c)
                                                #2  0x000055a78d869ba9 dbus_method_reply (/nix/store/sd1y0r035xrc23csqkc55b7qrfayqw3h-connman-1.43/bin/connmanctl + 0x6ba9)
                                                #3  0x00007f478bf9d0f6 dbus_connection_dispatch (libdbus-1.so.3 + 0x1a0f6)
                                                #4  0x000055a78d873ee8 message_dispatch (/nix/store/sd1y0r035xrc23csqkc55b7qrfayqw3h-connman-1.43/bin/connmanctl + 0x10ee8)
                                                #5  0x00007f478be82989 g_idle_dispatch (libglib-2.0.so.0 + 0x60989)
                                                #6  0x00007f478be84a2d g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62a2d)
                                                #7  0x00007f478be87eb8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65eb8)
                                                #8  0x00007f478be889a7 g_main_loop_run (libglib-2.0.so.0 + 0x669a7)
                                                #9  0x000055a78d871854 __connmanctl_input_init (/nix/store/sd1y0r035xrc23csqkc55b7qrfayqw3h-connman-1.43/bin/connmanctl + 0xe854)
                                                #10 0x00007f478ba2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                #11 0x00007f478ba2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                #12 0x000055a78d8699f5 _start (/nix/store/sd1y0r035xrc23csqkc55b7qrfayqw3h-connman-1.43/bin/connmanctl + 0x69f5)
                                                ELF object binary architecture: AMD x86-64
```
