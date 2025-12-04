From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: build from source
Date: Thu, 04 Dec 2025 20:14:22 +0000
Message-ID: <463880.rc2590436477@nixpkgs.nixlore.dev>
In-Reply-To: <463880.rc2590433061@nixpkgs.nixlore.dev>
References: <463880@nixpkgs.nixlore.dev> <463880.rc2590433061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463880#discussion_r2590436477
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
> @@ -1,31 +1,79 @@
> [...]
> +    makeBinaryWrapper
> +  ];
> +
> +  # workaround for https://github.com/nrwl/nx/issues/22445
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    faketty pnpm run bundle-for-release --disableRemoteCache=true --nxBail=true --outputStyle=static

It wants a TTY, piping to cat will not work. I have tried and it has failed.
