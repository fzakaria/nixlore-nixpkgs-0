From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 02 Apr 2026 20:18:16 +0000
Message-ID: <501334.rc3030147647@nixpkgs.nixlore.dev>
In-Reply-To: <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r3030147647
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -84,13 +108,60 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru.tests.mpi-test = testers.runCommand {
> +    name = "mpich-mpi-test";
> +    inherit stdenv;
> +    buildInputs = [
> +      finalAttrs.finalPackage
> +    ];
> +    script = ''
> +      $CC ${./mpi_test.c} -o mpi_test -lmpi

Doh, might as well use `mpicc` while we're at it. Fixing.
