From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-{single,multi}-disk-zfs-image: fix references to kernel modules
Date: Mon, 10 Nov 2025 19:07:49 +0000
Message-ID: <460070.rc2511659551@nixpkgs.nixlore.dev>
In-Reply-To: <460070.rc2510795036@nixpkgs.nixlore.dev>
References: <460070@nixpkgs.nixlore.dev> <460070.rc2510795036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460070#discussion_r2511659551
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
> @@ -126,6 +126,7 @@ let
>      with config.boot;
>      [
>        kernelPackages.kernel
> +      (lib.getOutput "modules" kernelPackages.kernel)
>        kernelPackages.${pkgs.zfs.kernelModuleAttribute}

> Do we actually need kernelPackages.kernel still? Does it have any modules that are relevant to this?

Yes:

```
nixos-disk-image> qemu: could not open kernel file '/nix/store/9ddshcwb4cv917kjdjp1fc6qynp62iap-kernel-modules/bzImage': No such file or directory
```

> Also, do we now need to fetch the modules output of kernelPackages.${pkgs.zfs.kernelModuleAttribute} as well?

No. This is not the kernel package, but the derivation containing the zfs module (i.e. in any way it should always be the default output I'd argue)
