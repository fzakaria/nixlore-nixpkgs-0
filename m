From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {linuxPackages.,}virtualbox linuxPackages.virtualboxGuestAdditions: move to by-name
Date: Wed, 25 Nov 2026 15:16:04 +0000
Message-ID: <588287.rc4696992354@nixpkgs.nixlore.dev>
In-Reply-To: <588287.patch.c47f6ea2fcb7@nixpkgs.nixlore.dev>
References: <588287@nixpkgs.nixlore.dev> <588287.patch.c47f6ea2fcb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588287#discussion_r4696992354
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -530,13 +530,9 @@ in
>  
>          virtio_vmmci = callPackage ../os-specific/linux/virtio_vmmci { };
>  
> -        virtualbox = callPackage ../os-specific/linux/virtualbox {
> -          virtualbox = pkgs.virtualboxHardened;
> -        };
> +        virtualbox = callPackage ../os-specific/linux/virtualbox { };

This breaks the `virtualbox-host.nix` module, which stil uses the plain `virtualbox` argument:

https://github.com/NixOS/nixpkgs/blob/6e58fd8b236d65825926fb80d080b323266b3c5c/nixos/modules/virtualisation/virtualbox-host.nix#L20-L22

```
       … while evaluating definitions from `/nix/store/mg2cbakykwxl3hf76ia02zv5xac94kqx-source/nixos/modules/system/boot/kernel.nix':

       … while evaluating the option `boot.extraModulePackages':

       … while evaluating definitions from `/nix/store/mg2cbakykwxl3hf76ia02zv5xac94kqx-source/nixos/modules/virtualisation/virtualbox-host.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'virtualbox'
       at «github:NixOS/nixpkgs/6ff04cacda7e836e602bb6ecd84ca5487fbc6ffe?narHash=sha256-x1FG2Wwz9pa1nIe3eRsCPzrU9Y5y5Ockg9RUmABdZGk%3D»/pkgs/os-specific/linux/virtualbox/default.nix:1:1:
            1| {
             | ^
            2|   stdenv,
```

We can either revert this change or pass `virtualboxHardened = virtualbox;` in the module
