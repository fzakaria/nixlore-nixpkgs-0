From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Mon, 02 Mar 2026 15:08:07 +0000
Message-ID: <492341.c3984963961@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-3984963961
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000

> I would go on with that PR for now since I think we are in a much better position right now than we were before.

I agree, this is shaping up nicely, just frustrating that the actual functionality of the library is running into the same issue I had.

> Can you build the package without stripping, start the binary with gdb and then type and run the following:
```console
$ nix run nixpkgs#gdb -- -ex run -ex bt --args \
    ./result/bin/cliraop -alac -secret 'SuperSecret' -volume 50 192.168.0.99 /path/to/music.m4a
GNU gdb (GDB) 17.1
Copyright (C) 2025 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from ./result/bin/cliraop...
Starting program: /nix/store/qxjm670w5cy92yvamh6ad3ynmhs4hb42-libraop-0-unstable-2026-02-09/bin/cliraop -alac -secret SuperSecret -volume 50 192.168.0.99 /path/to/music.m4a
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libthread_db.so.1".
[09:16:44.988] main:480 Binding to 192.168.0.98 [eno1] with mask 0xffffff00
[09:16:44.988] main:537 Using existing audio source: /path/to/music.m4a (file)
[09:16:44.996] raopcl_create:716 [0x5555555bdd70]: using ALAC coding
[09:16:44.997] main:650 Connecting to player: 192.168.0.99 (192.168.0.99:5000)
[09:16:45.101] raopcl_connect:1003 [0x5555555bdd70]: local interface 192.168.0.98
[09:16:45.126] exec_request:722 [0x5555555bb790]: Body data len 96
[New Thread 0x7ffff72546c0 (LWP 1755500)]
[09:16:55.192] exec_request:655 [0x5555555bb790]: response :  request failed

Thread 1 "cliraop" received signal SIGSEGV, Segmentation fault.
0x00007ffff7412a24 in __pthread_clockjoin_ex () from /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libc.so.6
#0  0x00007ffff7412a24 in __pthread_clockjoin_ex () from /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/libc.so.6
#1  0x000055555556567a in _raopcl_terminate_rtp (p=p@entry=0x5555555bdd70) at src/raop_client.c:737
#2  0x0000555555565720 in _raopcl_disconnect (p=p@entry=0x5555555bdd70, force=force@entry=true) at src/raop_client.c:1141
#3  0x00005555555675b6 in raopcl_connect (p=0x5555555bdd70, peer=..., destport=<optimized out>, set_volume=set_volume@entry=true) at src/raop_client.c:1097
#4  0x000055555555ff21 in main (argc=<optimized out>, argv=<optimized out>) at src/cliraop.c:651
(gdb)
```
