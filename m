From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/{shoko,shoko-webui}: fix to only use stable versions; nixos/shoko: fix linkFarm
Date: Fri, 09 Jan 2026 11:12:22 +0000
Message-ID: <476922.rc2675791810@nixpkgs.nixlore.dev>
In-Reply-To: <476922.rc2675405080@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev> <476922.rc2675405080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922#discussion_r2675791810
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko/package.nix b/pkgs/by-name/sh/shoko/package.nix
> @@ -38,7 +40,17 @@ buildDotnetModule (finalAttrs: {
> [...]
> +        extraArgs = [
> +          "--version-regex"
> +          ''v([0-9]+\.[0-9]+\.[0-9]+).*''
> +          "--src-only"
> +        ];
> +      })
> +      finalAttrs.passthru.fetch-deps
> +    ];

Thanks :)
Somehow I missed them even though it's linked to this PR. I see they create dev tags but not releases for them.
~~Version regex looks good.~~ At the end of the version regex, why are we matching `.*`?

Those PRs also update `deps.json`, so my only remaining question is what does nix-update with `--src-only` and running `fetch-deps` separately solve. I don't think it skips updating `deps.json` after specifying a `--version-regex`.
