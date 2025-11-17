From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 09:49:58 +0000
Message-ID: <456989.rc2533415609@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533122332@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533122332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2533415609
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -126,49 +117,136 @@ in
> [...]
> +      openFirewall = lib.mkOption {
> +        type = lib.types.bool;
> +        default = lib.elem cfg.settings.bind_to_address [
> +          "any"
> +          "0.0.0.0"
> +        ];
> +        defaultText = lib.literalExpression ''
> +          elem config.services.mpd.settings.bind_to_address ["any" "0.0.0.0"]

I used `builtins.elem` as `lib.elem` is just aliased to it.
