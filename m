From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Fri, 04 Sep 2026 23:43:53 +0000
Message-ID: <547612.rc3938604242@nixpkgs.nixlore.dev>
In-Reply-To: <547612.patch.3795763b4239@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev> <547612.patch.3795763b4239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#discussion_r3938604242
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -139,15 +140,22 @@ in
> [...]
> +            )
> +
> +            if [[ -n "$NIX_NPM_REGISTRY" ]]; then
> +              installFlagsArray+=("--registry=$NIX_NPM_REGISTRY")
> +            fi
> +
>              # pnpm is going to warn us about using --force
>              # --force allows us to fetch all dependencies including ones that aren't meant for our host platform

Maybe this comment could be moved up to `installFlagsArray`'s declaration.
