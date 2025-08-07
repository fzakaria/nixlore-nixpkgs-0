From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Thu, 07 Aug 2025 15:38:13 +0000
Message-ID: <430636.rc2260712954@nixpkgs.nixlore.dev>
In-Reply-To: <430636.r3097672441@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.r3097672441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2260712954
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/settings.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/settings.conf
> @@ -87,7 +87,7 @@ modules-search: [ local, /run/current-system/sw/lib/calamares/modules ]
>  # YAML: list of maps of string:string key-value pairs.
>  instances:
>  - id:       unfree
> -  module:   packagechooserq
> +  module:   notesqml

It seems like Calamares don’t expect `notesqml` to be used for actual decisions rather than just static stuff. Is there a reason we move from `packagechooserq` here? Maybe there’s a nicer way to do this that also lets us skip `global.patch`? I’m okay punting that to later work though since the amount of simplification is really nice.
