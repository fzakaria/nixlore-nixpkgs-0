From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: build from source
Date: Thu, 04 Dec 2025 23:27:05 +0000
Message-ID: <463880.rc2590928504@nixpkgs.nixlore.dev>
In-Reply-To: <463880.rc2590681900@nixpkgs.nixlore.dev>
References: <463880@nixpkgs.nixlore.dev> <463880.rc2590681900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463880#discussion_r2590928504
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
> @@ -1,39 +1,84 @@
> [...]
> +    rm -rf dist/*.map
> +    mv dist/* $out/lib/node_modules/@shopify/cli/dist
> +    mv bin/run.js $out/lib/node_modules/@shopify/cli/bin/run.js
> +    mv package.json oclif.manifest.json $out/lib/node_modules/@shopify/cli
> +    popd
> +    # Install runtime dependencies
> +    rm -rf node_modules
> +    pnpm config set nodeLinker hoisted

No, we only want this for the installPhase.

If we do it earlier it messes with the pnpm configHook
