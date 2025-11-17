From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 15:48:02 +0000
Message-ID: <456989.rc2534606776@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533248263@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533248263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2534606776
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -126,49 +117,136 @@ in
> [...]
>  
> -      user = lib.mkOption {
> -        type = lib.types.str;
> -        default = name;
> -        description = "User account under which MPD runs.";
> +      openFirewall = lib.mkOption {
> +        type = lib.types.bool;
> +        default = lib.elem cfg.settings.bind_to_address [

I think I would prefer to just note it in `bind_to_address` instead. Either one is fine though. At some point, it should probably be taken up as a suggested guideline and/or treewide change and discussed by more people, but that's out of scope here :)
