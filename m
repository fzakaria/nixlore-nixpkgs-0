From: "kerfuzzle" <kerfuzzle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: crash (segfault) at launch on nixos-unstable `17f6bd1`
Date: Thu, 31 Jul 2025 13:51:07 +0000
Message-ID: <429271.c3140059255@nixpkgs.nixlore.dev>
In-Reply-To: <429271@nixpkgs.nixlore.dev>
References: <429271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429271#issuecomment-3140059255
X-GitHub-Login: kerfuzzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if this is of use but I thought I would mention it anyways since I'm running into the same issue:
I was fiddling around with hyprland multi-GPU support last night and rebooted whilst trying to debug, this was my first reboot after switching to a nixpkgs commit later than `7fd36ee82c0275fb545775cc5e4d30542899511d` and only then did I start to run into the issues described above. Because I happened to be working with files in `/dev/dri/by-path` I noticed that the contents changed after rebooting:
(`pci-0000:00:02.0` is the intel iGPU and `pci-0000:01:00.0` is the nvidia dGPU)
**Before:**
 ```
pci-0000:00:02.0-card -> ../card1
pci-0000:00:02.0-platform-simple-framebuffer.0-card -> ../card0
pci-0000:00:02.0-render -> ../renderD128
pci-0000:01:00.0-card -> ../card0
pci-0000:01:00.0-render -> ../renderD129
```
`card1` and `card0` both in `/dev/dri`
**After:**
```
pci-0000:00:02.0-card -> ../card1
pci-0000:00:02.0-platform-simple-framebuffer.0-card -> ../card0
pci-0000:00:02.0-render -> ../renderD128
pci-0000:01:00.0-card -> ../card2
pci-0000:01:00.0-render -> ../renderD129
```
 `card1` and `card2` are present but `card0` is not in `/dev/dri/`.
