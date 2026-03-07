From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glitchtip: 5.2.1 -> 6.0.9 -> 6.1.4
Date: Sat, 07 Mar 2026 16:41:46 +0000
Message-ID: <497264.rc2900048209@nixpkgs.nixlore.dev>
In-Reply-To: <497264.patch.7bfe8919ea50@nixpkgs.nixlore.dev>
References: <497264@nixpkgs.nixlore.dev> <497264.patch.7bfe8919ea50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497264#discussion_r2900048209
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -235,34 +279,58 @@ in
> [...]
> +        forceSSL = lib.mkDefault true;
> +        locations = {
> +          "/".proxyPass = "http://${cfg.settings.GRANIAN_HOST}:${toString cfg.settings.GRANIAN_PORT}";
> +          "/static/" = {
> +            root = pkg;
> +            extraConfig = ''
> +              rewrite ^/(.*)$ /lib/glitchtip/$1 break;
>              '';

```suggestion
            root = "${pkg}/lib/glitchtip";
```

not tested, but shouldn't this work as well?
