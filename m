From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Tue, 19 May 2026 04:12:38 +0000
Message-ID: <519802.rc3263587388@nixpkgs.nixlore.dev>
In-Reply-To: <519802.rc3263482969@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev> <519802.rc3263482969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#discussion_r3263587388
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

It [looks like](https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/26034787715/job/76529874495#step:6:22257) the darwin builds can't find `blas` on their own (whereas the linux builds [can](https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/26034787715/job/76529874451#step:6:2502)).
