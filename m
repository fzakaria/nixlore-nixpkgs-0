From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage,fetchNpmDeps: customization/override improvements
Date: Sat, 22 Aug 2026 19:32:28 +0000
Message-ID: <547157.rc3836839183@nixpkgs.nixlore.dev>
In-Reply-To: <547157.patch.4920e5204514@nixpkgs.nixlore.dev>
References: <547157@nixpkgs.nixlore.dev> <547157.patch.4920e5204514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547157#discussion_r3836839183
X-GitHub-Login: RossSmyth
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

Should all of these be `finalAttrs.npmDeps*`? Then the user doesn't have to override the FOD directly. Unsure what the preferred way of FOD overrides are.
