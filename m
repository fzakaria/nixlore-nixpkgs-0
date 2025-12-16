From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpd: fix warning evaluation of bind_to_address
Date: Tue, 16 Dec 2025 14:11:49 +0000
Message-ID: <471284.rc2623438103@nixpkgs.nixlore.dev>
In-Reply-To: <471284.rc2623326507@nixpkgs.nixlore.dev>
References: <471284@nixpkgs.nixlore.dev> <471284.rc2623326507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471284#discussion_r2623438103
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -371,13 +371,16 @@ in
> [...]
> -            "127.0.0.1"
> -          ])
> +          (
> +            !(builtins.elem cfg.settings.bind_to_address [
> +              "localhost"
> +              "127.0.0.1"
> +            ])
> +            || (lib.hasPrefix "/" cfg.settings.bind_to_address)

Thanks for the accuracy! That is indeed correct I think, but I wrote something a bit more readable IMO that should be equivalent.
