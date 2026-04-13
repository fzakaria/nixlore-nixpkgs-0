From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: doesn't provide mpicc / mpic++ / ... executables, FindMPI.cmake not working
Date: Mon, 13 Apr 2026 07:45:41 +0000
Message-ID: <507669.c4234674435@nixpkgs.nixlore.dev>
In-Reply-To: <507669@nixpkgs.nixlore.dev>
References: <507669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507669#issuecomment-4234674435
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if that's what you are doing @RaphaelTarita, but I wouldn't put `openmpi.dev` or `openmpi` in `environment.systemPackages`. Usually, if you use a `flake.nix` or `shell.nix` for development, I'd put `openmpi` (and not `openmpi.dev`) in `nativeBuildInputs` of the `mkShell` arguments - this should naturally include in your shell all the `.dev` executables of all `nativeBuildInputs`.

As it seems this is resolved for you, I'll close the issue :).
