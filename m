From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/{shoko,shoko-webui}: fix to only use stable versions; nixos/shoko: fix linkFarm
Date: Fri, 09 Jan 2026 10:52:11 +0000
Message-ID: <476922.rc2675730244@nixpkgs.nixlore.dev>
In-Reply-To: <476922.rc2675405080@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev> <476922.rc2675405080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922#discussion_r2675730244
X-GitHub-Login: diniamo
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

#476773 #474969
