From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: mpi: dependencies -> propagatedBuildInputs
Date: Thu, 30 Oct 2025 09:02:51 +0000
Message-ID: <456784.c3466754744@nixpkgs.nixlore.dev>
In-Reply-To: <456784@nixpkgs.nixlore.dev>
References: <456784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456784#issuecomment-3466754744
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This project builds on master. Why does it need the `propagatedBuildInputs` in your example? Or is this a runtime issue because of `mpirun`?
>
> > Searching nixpkgs/github, i found most project that use mpi4py.h will also require mpi in build environment.

That's true, it build even if we make mpi the buildInputs of mpi4py. Because adios2/hdf5 propagated from buildInputs dolfinx will also propagate mpi to build env. However, fenics-doflinx do need the header file <mpi.h> included in <mpi4py/mpi4py.h> when [cythoning](https://github.com/FEniCS/dolfinx/blob/8b18cc920fa78bf897c1d88e6a93118dbfa00e5c/python/dolfinx/wrappers/dolfinx_wrappers/caster_mpi.h#L10).

> > For now, i have not found exactly the project that will benefit from the propagation of mpi.
>
> If we increase the closure size but solve no known problem with this change, maybe we should not propagate mpi then?

That's another solution i agree with. We only need to propagateBuildInputs (toPythonModule (lib.getBin mpi)) to python environment which is small in closure size compared to  (lib.getDev mpi). If downstream packages (e.g. python3Packages.firedrake but firedrake require mpi.h directly) do need the mpi.h header when cythoning, we can manually add mpi to buildInputs.

Note: dependencies and propagateBuildInputs are effectively the same in buildPythonPackages, hence this pr trigger no rebuild. This pr rename dependencies to propagateBuildInputs because dependencies are the keyword for python dependencies only.
