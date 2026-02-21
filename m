From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: Fixes code generation to use generic arch, not native
Date: Sat, 21 Feb 2026 03:25:45 +0000
Message-ID: <491562.rc2835767933@nixpkgs.nixlore.dev>
In-Reply-To: <491562.rc2835763443@nixpkgs.nixlore.dev>
References: <491562@nixpkgs.nixlore.dev> <491562.rc2835763443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491562#discussion_r2835767933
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

I don't think so, because I worry that would break the darwin builds.

(Unfortunately due to the multiple-day delays on ofborg, I can't test it)

Oh - Just saw it was a warn.

Yes - I can add it.
