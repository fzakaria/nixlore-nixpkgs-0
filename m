From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Fri, 05 Dec 2025 09:29:15 +0000
Message-ID: <456989.rc2591995713@nixpkgs.nixlore.dev>
In-Reply-To: <456989.patch.53943b006f4a@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.patch.53943b006f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2591995713
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -126,48 +142,144 @@ in
> [...]
> -        default = name;
> -        description = "Group account under which MPD runs.";
> +      openFirewall = lib.mkOption {
> +        type = lib.types.bool;
> +        default = builtins.elem cfg.settings.bind_to_address [
> +          "any"
> +          "0.0.0.0"
> +        ];

Maybe this is a bit much magic, defaults depending on other values can be surprising. I'm also not aware of any other modules that do something similar.
