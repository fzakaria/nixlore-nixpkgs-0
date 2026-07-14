From: "jcam3ron" <jcam3ron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: 8.89.0 -> 9.3.0
Date: Tue, 14 Jul 2026 03:44:57 +0000
Message-ID: <541308.rc3575878761@nixpkgs.nixlore.dev>
In-Reply-To: <541308.rc3575148291@nixpkgs.nixlore.dev>
References: <541308@nixpkgs.nixlore.dev> <541308.rc3575148291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541308#discussion_r3575878761
X-GitHub-Login: jcam3ron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
> @@ -1,65 +1,148 @@
> [...]
> +
> +    dontConfigure = true;
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
> +      bun install \

Looks like there was an issue with the `bun` dependency being pulled in by the upstream build. I've updated now with a different approach that calls `bun build` directly with `--target bun` - this sidesteps the problem by using the nixpkgs version of bun instead.

Could you try re-running `nixpkgs-review`? I've tested on my Nixos machine and it's building there
