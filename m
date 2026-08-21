From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Fri, 21 Aug 2026 19:09:14 +0000
Message-ID: <478061.rc3832966831@nixpkgs.nixlore.dev>
In-Reply-To: <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev> <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#discussion_r3832966831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -143,25 +156,47 @@ stdenv.mkDerivation rec {
> [...]
> +    EXECSTRING="$XYCE_BINARY"
> +    PARALLEL_TESTS="''${NIX_BUILD_CORES}"
> +    NP="${if withMPI then "2" else "1"}"
> +    if [ $NP -gt 1 ]; then
> +      EXECSTRING="${mpi}/bin/mpirun -np $NP $EXECSTRING"
> +      PARALLEL_TESTS=$(expr $PARALLEL_TESTS / $NP)
> +      echo "Running $PARALLEL_TESTS in parallel across $NP MPI processes." > /dev/stderr
> +    fi

Same templating as below please
