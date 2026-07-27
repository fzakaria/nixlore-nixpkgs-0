From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_ng: support building python bindings
Date: Mon, 27 Jul 2026 14:20:47 +0000
Message-ID: <546283.rc3658054685@nixpkgs.nixlore.dev>
In-Reply-To: <546283.rc3658026807@nixpkgs.nixlore.dev>
References: <546283@nixpkgs.nixlore.dev> <546283.rc3658026807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546283#discussion_r3658054685
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
> @@ -28,12 +31,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    nativeBuildInputs = [
>      autoreconfHook
>      pkg-config
>      swig
> +  ]
> +  ++ lib.optionals withPython [
> +    python3Packages.python # m4

yes, same issue as in `libapparmor` for different bits, and m4 does do python, yes
