From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplify definitions of libcs
Date: Tue, 05 Aug 2025 21:34:47 +0000
Message-ID: <431251.rc2255397015@nixpkgs.nixlore.dev>
In-Reply-To: <431251.rc2255390505@nixpkgs.nixlore.dev>
References: <431251@nixpkgs.nixlore.dev> <431251.rc2255390505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431251#discussion_r2255397015
X-GitHub-Login: axelkar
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

Do you mean using `stdenvNoLibc` directly? I'm guessing it would work but it'll cause a mass-rebuild for musl users.
