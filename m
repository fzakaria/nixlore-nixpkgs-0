From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: mpi: dependencies -> propagatedBuildInputs
Date: Thu, 30 Oct 2025 08:47:00 +0000
Message-ID: <456784.c3466698043@nixpkgs.nixlore.dev>
In-Reply-To: <456784@nixpkgs.nixlore.dev>
References: <456784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456784#issuecomment-3466698043
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure that I fully understand the reasoning behind the change.

> Thanks, I meant the project fenics-dolfinx, the project use <mpi4py/mpi4py.h> when [cythoning](https://github.com/FEniCS/dolfinx/blob/8b18cc920fa78bf897c1d88e6a93118dbfa00e5c/python/dolfinx/wrappers/dolfinx_wrappers/caster_mpi.h#L10).

This project builds on master. Why does it need the `propagatedBuildInputs` in your example?
Or is this a runtime issue because of `mpirun`?

> Searching nixpkgs/github, i found most project that use mpi4py.h will also require mpi in build environment.

This is not specific to mpi4py. That is a feature of every library that uses MPI.
For an application, we require `mpirun`/`mpixec` (if not in a pmix environment). Here, you can add ` propagatedUserEnvPkgs = [ mpi ]` to make it available for `nix-env`, `nix profile`, and `nix shell`.
In the past we have added `propagatedBuildInputs = [ mpi ];` to applications to make the MPI utilities available in `nix-shell`. However, I would not do that anymore, since `nix shell` is a leaner way to run things (no `-dev` outputs needed).

> For now, i have not found exactly the project that will benefit from the propagation of mpi.

If we increase the closure size but solve no known problem with this change, maybe we should not propagate mpi then?
