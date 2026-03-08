From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iverilog: 12.0 -> 13.0
Date: Sun, 08 Mar 2026 18:08:16 +0000
Message-ID: <497168.rc2902209343@nixpkgs.nixlore.dev>
In-Reply-To: <497168.rc2897770622@nixpkgs.nixlore.dev>
References: <497168@nixpkgs.nixlore.dev> <497168.rc2897770622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497168#discussion_r2902209343
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/iverilog/package.nix b/pkgs/by-name/iv/iverilog/package.nix
> @@ -84,11 +76,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    export TMPDIR=$NIX_BUILD_TOP
> +    cd ivtest
> +    status=0
> +    perl vvp_reg.pl -B$(pwd)/.. || status=1
> +    perl vpi_reg.pl --with-pli1 -B$(pwd)/.. -M$(pwd)/../vpi || status=1
> +    unset IVL_ROOT
> +    unset IVERILOG_ICONFIG
> +    python3 vvp_reg.py || status=1

1. If it was working without the patch, and is now failing, this means that upstream did something that broke the test at some point. So I was suggesting to `git bisect` against the upstream repo and `nix-build`ing to decide whether a commit was good or bad.
2. If you are willing to, that would be very helpful.
3. If the test is not "critical", and if we have other means of ensuring that the software works fine, then I would be in favor of skipping this test and not include this intricate patch.
