From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: exclude aes_generic module for kernel >=7.0
Date: Tue, 24 Mar 2026 23:49:22 +0000
Message-ID: <501802.rc2984962225@nixpkgs.nixlore.dev>
In-Reply-To: <501802.patch.21f2ca90094c@nixpkgs.nixlore.dev>
References: <501802@nixpkgs.nixlore.dev> <501802.patch.21f2ca90094c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501802#discussion_r2984962225
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1138,7 +1148,9 @@ in
>        "dm_mod"
>        "dm_crypt"
>      ]
> -    ++ luks.cryptoModules
> +    ++ (builtins.filter (
> +      x: (versionOlder kernelPackages.kernel.version "7.0") || x != "aes_generic"

We should instead make the default conditional on this? Otherwise users of kernel 7.0 would still see the warning.
