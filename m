From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Tue, 19 May 2026 13:10:21 +0000
Message-ID: <519802.rc3266523386@nixpkgs.nixlore.dev>
In-Reply-To: <519802.rc3263482969@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev> <519802.rc3263482969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#discussion_r3266523386
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -181,8 +195,17 @@ stdenv.mkDerivation (finalAttrs: {
>      "MakeDocumentation=false"
>    ];
>  
> +  env.LDFLAGS = lib.concatStringsSep " " (
> +    lib.optionals stdenv.hostPlatform.isDarwin [
> +      "-lblas"

> It turns out that `-lblas` was required by `fflas-ffpack` if it was built with BLAS, while we can (and should) actually build everything with Accelerate.framework instead. I've opened #521859 for that.

Once that is merged, will we be good to remove the `env.LDFLAGS` bit?
