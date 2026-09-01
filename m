From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage,fetchNpmDeps: customization/override improvements
Date: Tue, 01 Sep 2026 17:12:09 +0000
Message-ID: <547157.rc3906547494@nixpkgs.nixlore.dev>
In-Reply-To: <547157.rc3836839183@nixpkgs.nixlore.dev>
References: <547157@nixpkgs.nixlore.dev> <547157.rc3836839183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547157#discussion_r3906547494
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -87,7 +66,29 @@ lib.extendMkDerivation {
> [...]
> +
> +          fetcherVersion = npmDepsFetcherVersion;
> +
> +          hash = npmDepsHash;
> +        });
>  
>        env = (args.env or { }) // {
>          NIX_NPM_FETCHER_VERSION = npmDepsFetcherVersion;

As far as I know, fetchers are expected to have defined function interface that returns a derivation. overrideAttrs is probably only useful for temporary hacks. Most packages take other package attributes as inputs though which is why overrideAttrs makes more sense there I think.
