From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: Fixes code generation to use generic arch, not native
Date: Sat, 21 Feb 2026 03:44:01 +0000
Message-ID: <491562.rc2835781112@nixpkgs.nixlore.dev>
In-Reply-To: <491562.rc2835763443@nixpkgs.nixlore.dev>
References: <491562@nixpkgs.nixlore.dev> <491562.rc2835763443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491562#discussion_r2835781112
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
> @@ -99,6 +99,17 @@ stdenv.mkDerivation rec {
> [...]
> +  # case.
> +  env.arch =
> +    if stdenv.hostPlatform.isx86_64 then
> +      "x86-64"
> +    else if stdenv.hostPlatform.isAarch64 then
> +      "armv8-a"
> +    else
> +      "native";

I've been out of the nixpkgs world for a few years.  I'm rusty :)
