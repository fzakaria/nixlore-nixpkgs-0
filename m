From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Fri, 05 Dec 2025 10:37:04 +0000
Message-ID: <456989.rc2592206084@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2591995713@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2591995713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2592206084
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

I hadn't seen it because it was collapsed in my view.
My personal preference would be to default `openFirewall` to false and print a warning if the value of `bind_to_address` is anything other than `"127.0.0.1"` or `"localhost"` AND `openFirewall` is `false`.
