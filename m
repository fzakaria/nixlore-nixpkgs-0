From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 7.5.5 -> 7.11.7
Date: Sun, 22 Nov 2026 13:00:56 +0000
Message-ID: <591716.rc4658203862@nixpkgs.nixlore.dev>
In-Reply-To: <591716.patch.769b28bcae44@nixpkgs.nixlore.dev>
References: <591716@nixpkgs.nixlore.dev> <591716.patch.769b28bcae44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591716#discussion_r4658203862
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/chhoto-url.nix b/nixos/modules/services/web-apps/chhoto-url.nix
> @@ -197,7 +206,12 @@ in
> [...]
>          RestrictSUIDSGID = true;
> -        SocketBindAllow = "tcp:${toString cfg.settings.port}";
> +        SocketBindAllow = [
> +          "tcp:${toString cfg.settings.port}"
> +        ]
> +        ++ lib.optional (
> +          cfg.settings.CHHOTO_HEALTH_PORT != 0
> +        ) "tcp:${toString cfg.settings.CHHOTO_HEALTH_PORT}";

`lib.optionals` should generally be preferred over `lib.optional`

```suggestion
        ++ lib.optionals (
          cfg.settings.CHHOTO_HEALTH_PORT != 0
        ) [ "tcp:${toString cfg.settings.CHHOTO_HEALTH_PORT}" ];
```
