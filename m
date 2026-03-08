From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iverilog: 12.0 -> 13.0
Date: Sun, 08 Mar 2026 16:01:30 +0000
Message-ID: <497168.rc2902031335@nixpkgs.nixlore.dev>
In-Reply-To: <497168.rc2897770622@nixpkgs.nixlore.dev>
References: <497168@nixpkgs.nixlore.dev> <497168.rc2897770622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497168#discussion_r2902031335
X-GitHub-Login: gonsolo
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

1. What's this supposed to mean?
2. Do you you want me to do it or are you doing it?
3. I see three other possibilities:
   1. We update without caring for the already failing test
   2. Use my fixed tests
   3. We remove the failing test
