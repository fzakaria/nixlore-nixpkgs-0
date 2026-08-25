From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.chrony: new option `keyFile`
Date: Tue, 25 Aug 2026 16:15:58 +0000
Message-ID: <548902.rc3854967008@nixpkgs.nixlore.dev>
In-Reply-To: <548902.rc3832244606@nixpkgs.nixlore.dev>
References: <548902@nixpkgs.nixlore.dev> <548902.rc3832244606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548902#discussion_r3854967008
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -152,6 +151,26 @@ in
>          '';
>        };
>  
> +      keyFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;

This change is fully backward compatible for users who do not need a keyfile, which is probably close to 100% of existing users of chrony on NixOS, otherwise there would have been complaints before now.

For people who are actually trying to use chrony's symmetric packet authentication, the existing setup doesn't work at all; they will have had to override the module somehow, to get the keyfile to be nonempty and placed in a location where its permissions can be the way the daemon wants.  This change means they don't have to kludge this anymore.

I think it does make sense to mention this in the release notes. I am happy to write something, but I don't know where to put it or how to format it, can you point me at instructions?
