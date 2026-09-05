From: "TheRedstoneDEV-DE" <TheRedstoneDEV-DE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 1.4.2 -> 1.4.3
Date: Sat, 05 Sep 2026 19:31:55 +0000
Message-ID: <559126.c5554261210@nixpkgs.nixlore.dev>
In-Reply-To: <559126@nixpkgs.nixlore.dev>
References: <559126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559126#issuecomment-5554261210
X-GitHub-Login: TheRedstoneDEV-DE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with `nix shell nixpkgs#nixpkgs-review -c nixpkgs-review pr 559126` and trying to launch the standalone version results in a segfault.
Debugging with GDB yields:
```
Thread 1 ".drumkv1_jack-w" received signal SIGSEGV, Segmentation fault.
0x00007ffff6431121 in void doActivate<false>(QObject*, int, void**) () from /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/lib/libQt6Core.so.6
```
Same thing with the LV2 plugin, it just crashes at loading.
I tested both on normal Wayland and forcing Xwlayland.
Note: This might be my environment, but shouldn't `nixpkgs-review` override that completely?
I do not know what I did last time to fix this and my bash history won't help me.
