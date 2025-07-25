From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: improve accuracy of moveToOutput
Date: Fri, 25 Jul 2025 15:49:59 +0000
Message-ID: <428317.rc2231480359@nixpkgs.nixlore.dev>
In-Reply-To: <428317.rc2231398660@nixpkgs.nixlore.dev>
References: <428317@nixpkgs.nixlore.dev> <428317.rc2231398660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428317#discussion_r2231480359
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -241,14 +239,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          (lib.concatStringsSep "\n")
>        ]}
> -      # A symlink to $\{lib.getDev pmix}/bin/pmixcc upstreeam puts here as well
> -      # from some reason.
> -      moveToOutput "bin/pcc" "''${!outputDev}"
> -
>        # Handle informative binaries about the compilation
> -      for i in {prte,ompi,oshmem}_info; do

prte_info is not in output or outputDev, this is a redundant move to output script that does not raise a failure.
