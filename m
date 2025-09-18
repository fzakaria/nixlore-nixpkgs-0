From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/phpfpm: add support for LoadCredential
Date: Thu, 18 Sep 2025 08:27:05 +0000
Message-ID: <442340.rc2358033456@nixpkgs.nixlore.dev>
In-Reply-To: <442340.patch.f44c900544cd@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev> <442340.patch.f44c900544cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340#discussion_r2358033456
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -153,6 +154,20 @@ let
>              details on configuration directives.
>            '';
>          };
> +
> +        systemdServiceName = mkOption {
> +          type = types.str;
> +          default = "phpfpm-${name}";

I'm not sure if that's really needed: I'd be strongly against ever changing the name anyways, given it's wayy too much fallout for IMHO questionable gain (non-blocking).
