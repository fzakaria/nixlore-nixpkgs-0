From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sane-backends: avoid LD_LIBRARY_PATH fuckery
Date: Wed, 04 Nov 2026 09:29:23 +0000
Message-ID: <582714.rc4465904879@nixpkgs.nixlore.dev>
In-Reply-To: <582714.rc4464124524@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev> <582714.rc4464124524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714#discussion_r4465904879
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
> @@ -96,16 +81,10 @@ in
> [...]
>        description = ''
>          Names of backends which are enabled by default but should be disabled.
> -        See `$SANE_CONFIG_DIR/dll.conf` for the list of possible names.
> +        See `/etc/sane.d/dll.conf` for the list of possible names.
>        '';
>      };
>  
> -    hardware.sane.configDir = lib.mkOption {

It's internal, so it's not supposed to be end user accessible.
