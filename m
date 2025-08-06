From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Wed, 06 Aug 2025 08:00:01 +0000
Message-ID: <430490.rc2256260494@nixpkgs.nixlore.dev>
In-Reply-To: <430490.patch.487e725463eb@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.patch.487e725463eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2256260494
X-GitHub-Login: roberth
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

I don't suppose it implements the `notify-reload` protocol?
