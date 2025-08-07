From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Thu, 07 Aug 2025 03:02:41 +0000
Message-ID: <430490.rc2258778681@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2256260494@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2256260494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2258778681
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

for my own reference this future PR can look something like...

```suggestion
        Type = if cfg.settings.systemd_interval or 0 > 0 then "notify-reload" else "notify";
```

and add to `finit`...
```
  finit.service = {
    nohup = cfg.settings.systemd_interval or 0 == 0;
  };
```
