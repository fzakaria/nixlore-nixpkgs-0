From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Fri, 27 Feb 2026 15:30:30 +0000
Message-ID: <492341.c3973564274@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-3973564274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Coming from #482345 -- thanks for the help. I've continued working on this but keep getting libraop binaries that crashes after a few seconds.
> 
> Actually, looks like this one does too:
> 
> ```
> $ nix build github:SuperSandro2000/nixpkgs/music-assistant-airplay#libraop
> $ ./result/bin/cliraop -alac -secret 'MyPairedSecret' -volume 50 192.168.0.147 /path/to/audio.m4a
> [15:38:17.816] main:480 Binding to 192.168.0.147 [eno1] with mask 0xffffff00
> [15:38:17.816] main:537 Using existing audio source: /path/to/audio.m4a (file)
> [15:38:17.816] raopcl_create:716 [0x55720271dfc0]: using ALAC coding
> Segmentation fault         (core dumped) /result/bin/cliraop -alac -secret 'MyPairedSecret' -volume 50 192.168.0.147 /path/to/audio.m4a
> ```
> 
> I got a working binary when I built on Arch, but from nixos I get this crash right after `using ALAC coding`.

```
[Fri Feb 27 16:08:51 2026] cliraop[922023]: segfault at 0 ip 0000000000000000 sp 00007ffda29abbb8 error 14 likely on CPU 7 (core 3, socket 0)
[Fri Feb 27 16:08:51 2026] Code: Unable to access opcode bytes at 0xffffffffffffffd6.
[Fri Feb 27 16:09:48 2026] cliraop[922380]: segfault at 0 ip 0000000000000000 sp 00007ffedac585a8 error 14 likely on CPU 4 (core 0, socket 0)
[Fri Feb 27 16:09:48 2026] Code: Unable to access opcode bytes at 0xffffffffffffffd6.
[Fri Feb 27 16:11:15 2026] cliraop[922935]: segfault at 0 ip 0000000000000000 sp 00007ffe8b9c8638 error 14 likely on CPU 2 (core 2, socket 0)
[Fri Feb 27 16:11:15 2026] Code: Unable to access opcode bytes at 0xffffffffffffffd6.
[Fri Feb 27 16:19:27 2026] cliraop[935077]: segfault at 0 ip 0000000000000000 sp 00007ffc4e742368 error 14 likely on CPU 0 (core 0, socket 0)
[Fri Feb 27 16:19:27 2026] Code: Unable to access opcode bytes at 0xffffffffffffffd6.
[Fri Feb 27 16:19:50 2026] cliraop[935808]: segfault at 0 ip 0000000000000000 sp 00007ffd08b3d2f8 error 14 likely on CPU 1 (core 1, socket 0)
[Fri Feb 27 16:19:50 2026] Code: Unable to access opcode bytes at 0xffffffffffffffd6.
[Fri Feb 27 16:20:26 2026] cliraop[936470]: segfault at 0 ip 0000000000000000 sp 00007fff752d94b8 error 14 likely on CPU 1 (core 1, socket 0)
[Fri Feb 27 16:20:26 2026] Code: Unable to access opcode bytes at 0xffffffffffffffd6.
[Fri Feb 27 16:20:28 2026] cliraop[936505]: segfault at 0 ip 0000000000000000 sp 00007ffea61a9898 error 14 likely on CPU 3 (core 3, socket 0)
[Fri Feb 27 16:20:28 2026] Code: Unable to access opcode bytes at 0xffffffffffffffd6.
[Fri Feb 27 16:20:42 2026] cliraop[936590]: segfault at 0 ip 0000000000000000 sp 00007ffcc866d918 error 14 likely on CPU 2 (core 2, socket 0)
[Fri Feb 27 16:20:42 2026] Code: Unable to access opcode bytes at 0xffffffffffffffd6.
```

bummer

Edit: linking against libcrypto helps 😂
