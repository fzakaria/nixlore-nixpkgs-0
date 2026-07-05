From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.7.5 -> 3.0.1
Date: Sun, 05 Jul 2026 16:38:57 +0000
Message-ID: <538371.rc3525240516@nixpkgs.nixlore.dev>
In-Reply-To: <538371.rc3523973532@nixpkgs.nixlore.dev>
References: <538371@nixpkgs.nixlore.dev> <538371.rc3523973532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538371#discussion_r3525240516
X-GitHub-Login: dav-wolff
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
> +    ln -s '${finalAttrs.passthru.plugin-core}' "$packageOut/build/plugins/immich-plugin-core"

I originally made this take the web derivation from finalAttrs to make it easier to override in this commit: https://github.com/NixOS/nixpkgs/commit/70b94cbb0b99ba59ecc943d2c38394b4cc67f75c

I'd assume this was done with the plugins derivation for similar reasons.
