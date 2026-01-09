From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/{shoko,shoko-webui}: fix to only use stable versions; nixos/shoko: fix linkFarm
Date: Fri, 09 Jan 2026 09:09:11 +0000
Message-ID: <476922.rc2675405080@nixpkgs.nixlore.dev>
In-Reply-To: <476922.patch.fd5ebb1a45d3@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev> <476922.patch.fd5ebb1a45d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922#discussion_r2675405080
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

Can you give an example where `nix-update-script { }` doesn't work out of the box?
I've glanced at upstream releases and most of them are stable and `nix-update` should grab the latest non-preview version by default.
`deps.json` should be updated by `nix-update` (which I think you know since you used `--src-only`).
