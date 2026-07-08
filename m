From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Wed, 08 Jul 2026 06:48:40 +0000
Message-ID: <538524.rc3541801750@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535235530@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535235530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3541801750
X-GitHub-Login: blackheaven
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

In the `v0.2.2` tag there is no `telegram` extra — `python-telegram-bot[socks,webhooks]`, `socksio`, and `python-socks` are all main dependencies (already packaged). The `telegram` extra group only exists on `main` (229 commits ahead of the tag). All feasible v0.2.2 extras are packaged; only `wecom`/`olostep` (no nixpkgs packages) and `dev` (test-only) are omitted.
