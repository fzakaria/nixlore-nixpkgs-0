From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Wed, 06 Aug 2025 22:28:45 +0000
Message-ID: <430490.rc2258445519@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2256260494@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2256260494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2258445519
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
> @@ -0,0 +1,182 @@
> [...]
> +  // lib.optionalAttrs (options ? systemd) {
> +
> +    systemd.service = {
> +      after = [ "network.target" ];
> +      documentation = [ "man:php-fpm(8)" ];
> +
> +      serviceConfig = {
> +        Type = "notify";

kinda, in a slightly unconventional way, if the configuration is correct

i will keep this PR as a "pristine" example of "converting" an existing service into a modular one... the next PR, adding `notify-reload` support, can serve as a good example of making a change to a regular service and propagating the change to a modular service 

let's not muddy the waters of this PR... but thanks for mentioning that! somehow this has slipped past the team so far 😅
