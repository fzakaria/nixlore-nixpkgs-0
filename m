From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: exclude aes_generic module for kernel >=7.0
Date: Mon, 30 Mar 2026 19:49:21 +0000
Message-ID: <501802.rc3011865328@nixpkgs.nixlore.dev>
In-Reply-To: <501802.patch.21f2ca90094c@nixpkgs.nixlore.dev>
References: <501802@nixpkgs.nixlore.dev> <501802.patch.21f2ca90094c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501802#discussion_r3011865328
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1126,13 +1128,41 @@ in
> [...]
> +    warnings =
> +      optional
> +        (
> +          (versionAtLeast kernelPackages.kernel.version "7.0")
> +          && (builtins.elem "aes_generic" luks.cryptoModules)
> +        )
> +        ''
> +          boot.initrd.luks.cryptoModules: "aes_generic" is no longer provided in kernel versions >= 7.0. This will fail if provided in a future version.

As far as I can tell, any situation where this warning triggers will also trigger the build error shown in https://github.com/NixOS/nixpkgs/pull/504812#issuecomment-4151156167. So it seems unnecessary as even in this marginal case of downstream customization the error will be handled appropriately.
