From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: build from source
Date: Thu, 04 Dec 2025 23:10:10 +0000
Message-ID: <463880.rc2590902216@nixpkgs.nixlore.dev>
In-Reply-To: <463880.rc2590434375@nixpkgs.nixlore.dev>
References: <463880@nixpkgs.nixlore.dev> <463880.rc2590434375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463880#discussion_r2590902216
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
> @@ -1,31 +1,79 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
> -    platforms = lib.platforms.all;

I believe that, for "will it build on hydra" purposes, it effectively defaults to `[ "aarch64-linux" "aarch64-darwin" "x86_64-linux" "x86_64-darwin" ]`: see https://github.com/NixOS/nixpkgs/blob/3d157128c9426ac79a77c81e1987a9fdbbb148d3/pkgs/top-level/release-lib.nix#L221-L225 and https://github.com/NixOS/nixpkgs/blob/3d157128c9426ac79a77c81e1987a9fdbbb148d3/ci/supportedSystems.json.

But https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages says that specifying `meta.platforms` is needed for binary substitutes, so I would probably do so :).
