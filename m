From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.24 -> 0.0.25
Date: Fri, 05 Jun 2026 16:24:58 +0000
Message-ID: <528484.rc3363959431@nixpkgs.nixlore.dev>
In-Reply-To: <528484.rc3363912680@nixpkgs.nixlore.dev>
References: <528484@nixpkgs.nixlore.dev> <528484.rc3363912680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528484#discussion_r3363959431
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -143,54 +104,72 @@ stdenv.mkDerivation (
> [...]
> -      done
> +      node scripts/update-release-package-versions.ts ${finalAttrs.version}
> +
> +      export npm_config_nodedir=${nodejs}
> +      export ELECTRON_SKIP_BINARY_DOWNLOAD=1
> +      pnpm rebuild --pending "''${pnpmInstallFlags[@]}"
> +
> +      pnpm vp run \

:rofl: :rofl: :rofl: 

I guess the manual hasn't updated yet because nixos-unstable hasn't updated since. Thanks for letting me know about this one as well hahaha
