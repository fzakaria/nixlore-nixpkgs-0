From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ezquake: 3.6.3 -> 3.6.8
Date: Fri, 09 Jan 2026 16:55:38 +0000
Message-ID: <476391.rc2676917177@nixpkgs.nixlore.dev>
In-Reply-To: <476391.patch.8873e7c1a092@nixpkgs.nixlore.dev>
References: <476391@nixpkgs.nixlore.dev> <476391.patch.8873e7c1a092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476391#discussion_r2676917177
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/ezquake/package.nix b/pkgs/by-name/ez/ezquake/package.nix
> @@ -35,31 +36,36 @@ stdenv.mkDerivation rec {
> [...]
>      ''
> -      mkdir -p $out/bin
> -      find .
> -      mv ezquake-${sys}-${arch} $out/bin/ezquake
> +      runHook preInstall
> +
> +      install -D \
> +        ezquake-${sys}-${arch} $out/bin/${finalAttrs.meta.mainProgram}

Changing `meta` attributes shouldn't cause a rebuild.
