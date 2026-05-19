From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Tue, 19 May 2026 06:26:47 +0000
Message-ID: <519802.rc3264121395@nixpkgs.nixlore.dev>
In-Reply-To: <519802.rc3263482969@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev> <519802.rc3263482969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#discussion_r3264121395
X-GitHub-Login: alejo7797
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

> It [looks like](https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/26034787715/job/76529874495#step:6:22257) the darwin builds can't find `blas` on their own (whereas the linux builds [can](https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/26034787715/job/76529874451#step:6:2502)).

From what I can tell, including `env.LDFLAGS = "-lblas";` makes it so BLAS is "found" at the `checking if sgemm_ is being linked in already... yes` step: https://github.com/Macaulay2/M2/blob/c6aff10750a8b8a7e221f04c72d3d8b90c902ea9/M2/m4/ax_blas.m4#L105

What happens without this environment variable? Does the "generic BLAS library" step (https://github.com/Macaulay2/M2/blob/c6aff10750a8b8a7e221f04c72d3d8b90c902ea9/M2/m4/ax_blas.m4#L231) misbehave somehow?
