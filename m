From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.7.5 -> 3.0.1
Date: Sat, 04 Jul 2026 22:57:30 +0000
Message-ID: <538371.rc3523970202@nixpkgs.nixlore.dev>
In-Reply-To: <538371.patch.f76955e38608@nixpkgs.nixlore.dev>
References: <538371@nixpkgs.nixlore.dev> <538371.patch.f76955e38608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538371#discussion_r3523970202
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-cli/package.nix b/pkgs/by-name/im/immich-cli/package.nix
> @@ -29,8 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> -    pnpm --filter @immich/sdk build
> -    pnpm --filter @immich/cli build
> +    pnpm --filter @immich/sdk --filter @immich/cli build

Using the `...` syntax allows us to skip declaring dependencies explicitly here. See https://pnpm.io/filtering#--filter-package_name-1

```suggestion
    pnpm --filter @immich/cli... build
```
