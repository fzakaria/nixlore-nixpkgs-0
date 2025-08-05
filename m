From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplify definitions of libcs
Date: Tue, 05 Aug 2025 22:45:57 +0000
Message-ID: <431251.rc2255485348@nixpkgs.nixlore.dev>
In-Reply-To: <431251.rc2255390505@nixpkgs.nixlore.dev>
References: <431251@nixpkgs.nixlore.dev> <431251.rc2255390505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431251#discussion_r2255485348
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
> @@ -1,11 +1,17 @@
> [...]
>    useBSDCompatHeaders ? true,
>  }:
>  let
> +  stdenv' = if stdenv.hostPlatform != stdenv.buildPlatform then stdenvNoLibc else stdenv;
> +in
> +let
> +  stdenv = stdenv';
> +

Yeah. It actually might not case a mass rebuild. But it is possible that it results in different things being produced.
