From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: build from source
Date: Thu, 04 Dec 2025 21:45:12 +0000
Message-ID: <463880.rc2590679475@nixpkgs.nixlore.dev>
In-Reply-To: <463880.patch.d1d2ecbfe4e0@nixpkgs.nixlore.dev>
References: <463880@nixpkgs.nixlore.dev> <463880.patch.d1d2ecbfe4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463880#discussion_r2590679475
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
> @@ -1,39 +1,84 @@
> [...]
> +    popd
> +    # Install runtime dependencies
> +    rm -rf node_modules
> +    pnpm config set nodeLinker hoisted
> +    pnpm install --offline --prod --force --ignore-scripts --frozen-lockfile
> +    mv node_modules $out/lib/node_modules/@shopify/cli/node_modules
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/shopify \

we usually have makeWrapper in postFixup
