From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-initrd-ng: fails on NixOS 26.05+ due to ncurses 6.6 case-hack broken symlinks in initrd
Date: Sun, 30 Aug 2026 18:51:49 +0000
Message-ID: <550124.c5470601471@nixpkgs.nixlore.dev>
In-Reply-To: <550124@nixpkgs.nixlore.dev>
References: <550124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550124#issuecomment-5470601471
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your steps to reproduce don't work.
```
nix build --expr '
  let f = builtins.getFlake "github:NixOS/nixpkgs/nixos-26.05"; in
  f.outputs.nixosConfigurations."aarch64-linux".config.system.build.vm
'
```
The nixpkgs flake does not have a `nixosConfigurations` output.

The case hack should never be observable to a linux builder on a case sensitive file system. The case hack is where Nix has to escape file names in a case insensitive file system in order to preserve conflicts in the NAR serialization; this escaping is introduced when a NAR is unpacked to a case insensitive FS, and it's interpreted / eliminated when serializing back to NAR. So the only way to actually see files with the case hack is to actually use a case insensitive FS for your nix store, which nixpkgs does not support on linux AFAIK.

So I can only imagine two ways you're encountering this:

1. You're cross compiling from darwin to linux. Note, I don't mean building via a linux VM on a darwin host. I mean like `import <nixpkgs> { localSystem = "aarch64-darwin"; crossSystem = "aarch64-linux"; }`. AFAIK this is unsupported, but I'd be happy to be corrected. Last I checked, cross compiling the kernel from darwin is essentially impossible. If there's a bug here, it's that NixOS modules are setting initrd store paths that can't work with the case hack, not a bug with make-initrd-ng; but it does not seem reasonable for us to fix those bugs unless we actually expect cross-compiling linux images from darwin to be a realistic goal.
2. The other way I could imagine you encountering this (and the more likely way) would be passing through your darwin host's Nix store to a linux VM that's doing these builds. This would effectively mean that you're using a case insensitive FS for the store of a linux builder, which as I said earlier I'm pretty sure nixpkgs does not support. If there's a bug here, it's that whatever you're using to run the VM is passing through the store FS in this unsupported way, but that would likely be very unrealistic to fix because it would require implementing Nix's bespoke case hack logic into some FS layer like virtiofsd or overlayfs or something.

It seems very likely that the bugs here are in platform level problems that we can't realistically fix. Please reopen if I'm wrong.
