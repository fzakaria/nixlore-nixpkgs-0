From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Wed, 06 Aug 2025 00:58:16 +0000
Message-ID: <430490.rc2255622513@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2255506423@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2255506423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2255622513
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
> @@ -0,0 +1,182 @@
> [...]
> +
> +    systemd.service = {
> +      after = [ "network.target" ];
> +      documentation = [ "man:php-fpm(8)" ];
> +
> +      serviceConfig = {
> +        Type = "notify";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -USR2 $MAINPID";

right now we have `process` which is a list... maybe down the road we will get an equivalent `reload` which can be  a list

for now i think we can leave as is, if that doesn't offend you too much :sweat_smile:
