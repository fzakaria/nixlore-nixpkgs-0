From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: build from source
Date: Thu, 04 Dec 2025 21:47:02 +0000
Message-ID: <463880.rc2590684365@nixpkgs.nixlore.dev>
In-Reply-To: <463880.patch.d1d2ecbfe4e0@nixpkgs.nixlore.dev>
References: <463880@nixpkgs.nixlore.dev> <463880.patch.d1d2ecbfe4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463880#discussion_r2590684365
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
> @@ -1,39 +1,84 @@
> [...]
> +
> +    mkdir -p $out/lib/node_modules/@shopify/cli/{dist,bin}
> +    mkdir -p $out/bin
> +    pushd packages/cli
> +    rm -rf dist/*.map
> +    mv dist/* $out/lib/node_modules/@shopify/cli/dist
> +    mv bin/run.js $out/lib/node_modules/@shopify/cli/bin/run.js
> +    mv package.json oclif.manifest.json $out/lib/node_modules/@shopify/cli

do we need to copy package.json to $out?
