From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.24 -> 0.0.25
Date: Fri, 05 Jun 2026 16:22:47 +0000
Message-ID: <528484.rc3363947972@nixpkgs.nixlore.dev>
In-Reply-To: <528484.rc3363912680@nixpkgs.nixlore.dev>
References: <528484@nixpkgs.nixlore.dev> <528484.rc3363912680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528484#discussion_r3363947972
X-GitHub-Login: qweered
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

This one was added just 3 days ago 😅 https://github.com/NixOS/nixpkgs/commit/3b8d94ca86e587df7cfaee83930e22251a06fb28
