From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/systems/platforms: Add ppc64; linux: Add 64-bit POWER settings, strip vmlinux kernels
Date: Fri, 09 Jan 2026 12:46:33 +0000
Message-ID: <447752.rc2676068490@nixpkgs.nixlore.dev>
In-Reply-To: <447752.rc2668254535@nixpkgs.nixlore.dev>
References: <447752@nixpkgs.nixlore.dev> <447752.rc2668254535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447752#discussion_r2676068490
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -512,6 +512,12 @@ lib.makeOverridable (
>            find -empty -type d -delete
>          '';
>  
> +        preFixup = lib.optionalString (kernelConf.target == "vmlinux") ''
> +          stripDebugList+=(
> +            vmlinux
> +          )

```
puna@Yubel ~/D/nixpkgs2 (init/ppc64-linux-kernel)> file /nix/store/c0301v0fkxncs9xl37xylc82dw5gnm09-linux-6.12.63/vmlinux
/nix/store/c0301v0fkxncs9xl37xylc82dw5gnm09-linux-6.12.63/vmlinux: ELF 64-bit MSB executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), statically linked, BuildID[sha1]=c0bc6b6fee49b1e1baa90f437e9f443d55496f08, not stripped
puna@Yubel ~/D/nixpkgs2 (init/ppc64-linux-kernel)> ll /nix/store/c0301v0fkxncs9xl37xylc82dw5gnm09-linux-6.12.63/vmlinux
-r-xr-xr-x 1 root root 48M  1. Jan 1970  /nix/store/c0301v0fkxncs9xl37xylc82dw5gnm09-linux-6.12.63/vmlinux*
puna@Yubel ~/D/nixpkgs2 (init/ppc64-linux-kernel)> ll /nix/store/kv17j5599nfqlf6h8ivh1mmkfx9d7b4s-linux-6.12.63-dev/vmlinux 
-r-xr-xr-x 1 root root 325M  1. Jan 1970  /nix/store/kv17j5599nfqlf6h8ivh1mmkfx9d7b4s-linux-6.12.63-dev/vmlinux*
```

Looks fine now :)
