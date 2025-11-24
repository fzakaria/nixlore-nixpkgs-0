From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Add versionCheckHook
Date: Mon, 24 Nov 2025 19:20:31 +0000
Message-ID: <464626.rc2557431641@nixpkgs.nixlore.dev>
In-Reply-To: <464626.rc2557387061@nixpkgs.nixlore.dev>
References: <464626@nixpkgs.nixlore.dev> <464626.rc2557387061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464626#discussion_r2557431641
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -75,18 +75,22 @@ buildGo125Module {
> [...]
> +  ];
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  doInstallCheck = true;
> +
>    meta = {
>      homepage = "https://caddyserver.com";
>      description = "Fast and extensible multi-platform HTTP/1-2-3 web server with automatic HTTPS";
> +    changelog = "https://github.com/caddyserver/caddy/releases/tag/v${finalAttrs.version}";

A quick `ripgrep` and it looks split between the two - I can see how the plaintext file would be useful for quickly looking at multiple versions, but I mostly use this as a convenience link for the bot update PRs.

Edit: also, just looked at the caddy repo and they don't maintain a changelog file over there.
