From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] segger-jlink: drop
Date: Tue, 14 Oct 2025 12:23:44 +0000
Message-ID: <447868.c3401534660@nixpkgs.nixlore.dev>
In-Reply-To: <447868@nixpkgs.nixlore.dev>
References: <447868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447868#issuecomment-3401534660
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I see that in the previous PR someone mentioned:
> 
> > Also, re: headless versions - even the core JLinkExe needs QT4 to display a license prompt window.
> 
> So maybe it won’t be trivial to add the CLI tools, in which case this PR as‐is seems like the best way forward.

I'm not sure about that:

```bash
~/.nix-profile/opt/SEGGER/JLink $ JLinkExe
SEGGER J-Link Commander V8.74 (Compiled Sep 30 2025 12:20:30)
DLL version V8.74, compiled Sep 30 2025 12:19:27

Connecting to J-Link via USB...FAILED: Cannot connect to J-Link.
J-Link>quit

~/.nix-profile/opt/SEGGER/JLink $ ldd JLinkExe
        linux-vdso.so.1 (0x00007ffce2fd5000)
        libdl.so.2 => /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libdl.so.2 (0x00007d9bc3265000)
        libc.so.6 => /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libc.so.6 (0x00007d9bc3000000)
        /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007d9bc326c000)
```
