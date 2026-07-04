From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.7.5 -> 3.0.1
Date: Sat, 04 Jul 2026 16:50:00 +0000
Message-ID: <538371.rc3523534394@nixpkgs.nixlore.dev>
In-Reply-To: <538371.patch.f76955e38608@nixpkgs.nixlore.dev>
References: <538371@nixpkgs.nixlore.dev> <538371.patch.f76955e38608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538371#discussion_r3523534394
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-cli/package.nix b/pkgs/by-name/im/immich-cli/package.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
>    inherit (immich) version src pnpmDeps;
>  
>    postPatch = ''
> -    local -r cli_version="$(jq -r .version cli/package.json)"
> +    local -r cli_version="$(jq -r .version packages/cli/package.json)"
>      test "$cli_version" = ${finalAttrs.version} \
>        || (echo "error: update immich-cli version to $cli_version" && exit 1)
>    '';

Can be removed. They now have the same version and we have `versionCheckHook` anyway.
