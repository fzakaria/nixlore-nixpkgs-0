From: "sydneymeyer" <sydneymeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sun, 12 Oct 2025 01:04:59 +0000
Message-ID: <449939.c3393794396@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3393794396
X-GitHub-Login: sydneymeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think
> 
>       boot.loader = {
>         systemd-boot.enable = true;
>         efi.canTouchEfiVariables = true;
>       };
> 
> is required to replace grub with systemd-boot.

Yes, it's implicit with lanzaboote, as lanzaboote does not support grub, i believe.

```
nix-repl> nixosConfigurations.fw.config.boot.loader.grub.enable
false
```

Futhermore, i have another system at nixos-25.05.810859.20c4598c84a6 running linux 6.17.0 with systemd 257.9, lanzaboote and systemd in initrd (luks rootfs unlock via ssh) which also runs just fine.

IIUC, "boot.loader.*" declares the used boot loader and "boot.initrd.systemd.enable" whether systemd should be included in the resulting ramdisk. Could be mistaken, though..
