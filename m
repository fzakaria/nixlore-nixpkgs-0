From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.7.5 -> 3.0.1
Date: Sat, 04 Jul 2026 17:51:01 +0000
Message-ID: <538371.rc3523621616@nixpkgs.nixlore.dev>
In-Reply-To: <538371.rc3523537775@nixpkgs.nixlore.dev>
References: <538371@nixpkgs.nixlore.dev> <538371.rc3523537775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538371#discussion_r3523621616
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -196,8 +196,8 @@ stdenv.mkDerivation (finalAttrs: {
>        -o -name '*.target.mk' \
>      \) -exec rm -r {} +
>  
> -    mkdir -p "$packageOut/build"
> -    ln -s '${finalAttrs.passthru.plugins}' "$packageOut/build/corePlugin"
> +    mkdir -p "$packageOut/build/plugins"
> +    ln -s '${finalAttrs.passthru.plugins}' "$packageOut/build/plugins/immich-plugin-core"

What's the point in having some attr in `passthru` if we are going to access it in the derivation anyway? Wouldn't it be easier to just add these as attrs directly?
