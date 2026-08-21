From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Fri, 21 Aug 2026 19:09:01 +0000
Message-ID: <478061.rc3832965284@nixpkgs.nixlore.dev>
In-Reply-To: <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev> <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#discussion_r3832965284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -143,25 +156,47 @@ stdenv.mkDerivation rec {
> [...]
> +    if [ ${lib.optionalString (!withMPI) "true"} ]; then
> +      $TEST_ROOT/TestScripts/run_xyce_regression \
> +        "$EXECSTRING" \
> +        --output="$(pwd)/Xyce_Test" \
> +        --xyce_test="$TEST_ROOT" \
> +        --onetest="Certification_Tests/BUG_397/diode.cir" \
> +        --resultfile="$(pwd)/diode_test_results"
> +    fi

Please use a nix condition to template those lines in and keep them out if the condition is not true
