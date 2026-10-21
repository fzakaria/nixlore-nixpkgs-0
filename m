From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: keep enough to rebuild images from `vmlinux`
Date: Wed, 21 Oct 2026 13:24:10 +0000
Message-ID: <571170.c6317188768@nixpkgs.nixlore.dev>
In-Reply-To: <571170@nixpkgs.nixlore.dev>
References: <571170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571170#issuecomment-6317188768
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit [a43236f](https://github.com/NixOS/nixpkgs/commit/a43236f0859d073bf65388fd89c1a9cad6eeb8cf) breaks building the modules on my NixOS config:
> 
> ```nix
> structuredAttrs is enabled
> pkgs.buildEnv error: two given paths contain a conflicting subpath:
>   `/nix/store/93n5879v79ljfdhaglr8p4kxndrgmq0d-v4l2loopback-0.15.4/lib/modules/7.2.11/modules.dep' and
>   `/nix/store/36c6ybh6gv1mbnfq5n5sbqy2ghbdcgsa-linux-7.2.11-modules/lib/modules/7.2.11/modules.dep'
> hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
> hint: `pkgs.nix-diff` can be used to compare derivations
> ```
> 
> Confirmed this by reverting.
> 
> kernel/boot config:
> 
> ```nix
>   boot.kernelPackages = pkgs.linuxPackages_latest;
>   boot.initrd.availableKernelModules = [
>     "xhci_pci"
>     "thunderbolt"
>     "nvme"
>     "usbhid"
>     "usb_storage"
>     "sd_mod"
>   ];
>   boot.initrd.kernelModules = [ ];
>   boot.kernelModules = [ "kvm-intel" "usblp" ];
>   boot.extraModulePackages = [ ];
> 
>   hardware.enableRedistributableFirmware = true;
>   boot.initrd.systemd.enable = true;
>   boot.supportedFilesystems.ntfs = true;
>   boot.loader.systemd-boot.enable = true;
> ```

this is fixed by #575861
