From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: exclude aes_generic module for kernel >=7.0
Date: Wed, 25 Mar 2026 02:29:40 +0000
Message-ID: <501802.rc2985360493@nixpkgs.nixlore.dev>
In-Reply-To: <501802.rc2984962225@nixpkgs.nixlore.dev>
References: <501802@nixpkgs.nixlore.dev> <501802.rc2984962225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501802#discussion_r2985360493
X-GitHub-Login: azban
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

I don't see a way to have an option in the config section. You can use `mkDefault` but, as far as I can tell, this doesn't actually make it an option. I don't think this is a strong reason to remove this from the documentation and require users to read the config definition to see how to set different modues.
