From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: exclude aes_generic module for kernel >=7.0
Date: Wed, 25 Mar 2026 01:20:19 +0000
Message-ID: <501802.rc2985197549@nixpkgs.nixlore.dev>
In-Reply-To: <501802.rc2984962225@nixpkgs.nixlore.dev>
References: <501802@nixpkgs.nixlore.dev> <501802.rc2984962225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501802#discussion_r2985197549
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

> You can't add filters to default arguments on options as far as I can tell. 

Unless you move them to the config part, just as the example in https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-1
