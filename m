From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lustrate: init module, for systemd initrd
Date: Sun, 12 Apr 2026 04:17:08 +0000
Message-ID: <509036.c4230719205@nixpkgs.nixlore.dev>
In-Reply-To: <509036@nixpkgs.nixlore.dev>
References: <509036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509036#issuecomment-4230719205
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd rather not reintroduce this if we don't have to. It's a pretty dangerous / fragile installation method and I've never really liked that we recommend it at all. There are better options, and the scenarios where none of them are applicable seem somewhere between incredibly niche and nonexistent. There's kexec, there's installing to another partition on the same disk, and of course there's just using a NixOS disk image in the first place. I'd rather address shortcomings in those options than do things like this. For instance, for systems that don't have enough memory for the NixOS squashfs that the kexec method uses, we could improve support for systemd's storage-target-mode.target so you can kexec into just an initrd and format / install NixOS remotely.

The use case I have isn't niche at all: it's for [nixos-bite](https://codeberg.org/whitequark/nixos-bite), which is *the* method of NixOS installation on VPSes that I and some other people use (I've never installed NixOS any other way). The advantage of it is that it's completely turnkey (I have no desire to figure out how to get a NixOS disk through the hoster UI, manually go through the installation steps, etc). Lustration works perfectly. If you think there is some better way to solve this problem I'm all ears (I'm a casual NixOS user at best).
