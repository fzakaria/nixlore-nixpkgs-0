From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: use finalAttrs.src for all immich derivations
Date: Tue, 11 Nov 2025 15:48:06 +0000
Message-ID: <460603.rc2514739728@nixpkgs.nixlore.dev>
In-Reply-To: <460603.rc2514570528@nixpkgs.nixlore.dev>
References: <460603@nixpkgs.nixlore.dev> <460603.rc2514570528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460603#discussion_r2514739728
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -111,51 +112,57 @@ let
> [...]
>    });
>  in
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "immich";
> -  inherit version src pnpmDeps;
> +  inherit version src;
> +  pnpmDeps = pnpmDeps finalAttrs.src;

With the version inlined src would rely on finalAttrs.version. If someone was overriding the version for some reason this would break the package. Is that what we want?
