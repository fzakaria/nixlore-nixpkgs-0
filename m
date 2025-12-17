From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: move netrcPhase invokation into build.sh and stringify `curlOpts` early
Date: Wed, 17 Dec 2025 19:45:43 +0000
Message-ID: <471172.rc2628417391@nixpkgs.nixlore.dev>
In-Reply-To: <471172.patch.d0f0e55689b5@nixpkgs.nixlore.dev>
References: <471172@nixpkgs.nixlore.dev> <471172.patch.d0f0e55689b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471172#discussion_r2628417391
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
> @@ -1,11 +1,90 @@
> [...]
>  }:
> +let
> +  testFlagAppending =
> +    args:
> +    testers.invalidateFetcherByDrvHash
> +      (fetchurl.override (previousArgs: {
> +        curl = (
> +          writeShellScriptBin "curl" ''

Nice trick!
