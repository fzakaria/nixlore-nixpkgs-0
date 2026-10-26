From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: run tests in parallel
Date: Mon, 26 Oct 2026 12:39:42 +0000
Message-ID: <579076.rc4377288661@nixpkgs.nixlore.dev>
In-Reply-To: <579076.patch.6f86969c4512@nixpkgs.nixlore.dev>
References: <579076@nixpkgs.nixlore.dev> <579076.patch.6f86969c4512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579076#discussion_r4377288661
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -267,8 +276,11 @@ let
>        enableParallelBuilding = true;
>  
>        doCheck = true;
> +      checkFlags = [ "VERBOSE_FAILURE_PROGRESS=1" ];
> +      checkTarget = "test"; # avoids setup.sh setting VERBOSE=y
>        preCheck = ''
>          patchShebangs util
> +        export HARNESS_JOBS=$NIX_BUILD_CORES

Maybe only set if the `enableParallelChecking` bash variable is non-empty, or set to 1 if empty? `$NIX_BUILD_CORES` is the raw `--cores` value and doesn't honour whether `enableParallelBuilding` / `enableParallelChecking` / `enableParallelInstalling` is `true` or `false`. Those attributes may be overridden.
