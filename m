From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux/hardening: miscellaneous config updates
Date: Mon, 29 Dec 2025 18:40:09 +0000
Message-ID: <474719.rc2651540281@nixpkgs.nixlore.dev>
In-Reply-To: <474719.rc2650910156@nixpkgs.nixlore.dev>
References: <474719@nixpkgs.nixlore.dev> <474719.rc2650910156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474719#discussion_r2651540281
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/config.nix b/pkgs/os-specific/linux/kernel/hardened/config.nix
> @@ -67,8 +70,8 @@ assert (lib.versionAtLeast version "4.9");
>  
>    GCC_PLUGINS = yes; # Enable gcc plugin options
>  
> -  GCC_PLUGIN_STRUCTLEAK = option yes; # A port of the PaX structleak plugin
> -  GCC_PLUGIN_STRUCTLEAK_BYREF_ALL = option yes; # Also cover structs passed by address
> +  GCC_PLUGIN_STRUCTLEAK = whenOlder "5.9" yes; # A port of the PaX structleak plugin
> +  GCC_PLUGIN_STRUCTLEAK_BYREF_ALL = whenOlder "5.9" yes; # Also cover structs passed by address

If we no longer support 5.9, should I just remove the `GCC_PLUGIN_STRUCTLEAK` options?
