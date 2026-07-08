From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Wed, 08 Jul 2026 03:06:05 +0000
Message-ID: <538524.rc3540961562@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535235530@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535235530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3540961562
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobot/package.nix b/pkgs/by-name/na/nanobot/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +      typer
> +      websocket-client
> +      websockets
> +    ]
> +    ++ python-telegram-bot.optional-dependencies.socks
> +    ++ python-telegram-bot.optional-dependencies.webhooks;
> +
> +  optional-dependencies = with python3Packages; {

Look like a lot are still missing (
```toml
telegram = [
    "python-telegram-bot[socks,webhooks]>=22.6,<23.0",
    "socksio>=1.0.0,<2.0.0",
    "python-socks[asyncio]>=2.8.0,<3.0.0; sys_platform != 'win32'",
]
```for example)
