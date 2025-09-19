From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Fri, 19 Sep 2025 15:50:08 +0000
Message-ID: <444217.rc2363386410@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2363386410
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +  postHook = ''
> +    withoutHooks() {
> +      originalRunHook="$(declare -f runHook)"
> +      runHook() { :; }
> +      "$1"
> +      eval "$originalRunHook"
> +    }
> +  '';

What I would do is:

1. set `dontCargoInstall` or `dontNpmInstall` and other `dont*` flags
2. Then just manually run `runHook cargoBuildHook` and such in each phase.
