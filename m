From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: mpi: dependencies -> propagatedBuildInputs
Date: Thu, 30 Oct 2025 01:30:56 +0000
Message-ID: <456784.c3465778204@nixpkgs.nixlore.dev>
In-Reply-To: <456784@nixpkgs.nixlore.dev>
References: <456784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456784#issuecomment-3465778204
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe something you use in your development setup? If so it'd help you demonstrate the issue you try to solve.

Thanks, I meant the project fenics-dolfinx, the project use <mpi4py/mpi4py.h> when [cythoning]( https://github.com/FEniCS/dolfinx/blob/8b18cc920fa78bf897c1d88e6a93118dbfa00e5c/python/dolfinx/wrappers/dolfinx_wrappers/caster_mpi.h#L10). However, python3Packages.fenics-dolfinx have complicated dependencies graph, adios2/hdf5 propagated from buildInputs dolfinx will also propagate mpi to build env. So python3Packages.fenics-doflinx is not a example that fail to build if we make mpi a buildInputs of python3Packages.mpi4py.
Searching nixpkgs/github, i found most project that use mpi4py.h will also require mpi in build environment. For now, i have not found exactly the project that will benefit from the propagation of mpi.
But i do think we need propagate mpi from python3Packages.mpi4py because the header file mpi4py/mpi4py.h looks like.
```
/* Author:  Lisandro Dalcin   */
/* Contact: dalcinl@gmail.com */

#ifndef MPI4PY_H
#define MPI4PY_H

#include <mpi.h>

#if (MPI_VERSION < 3) && !defined(PyMPI_HAVE_MPI_Message)
#if !defined(MPI_Message) && !defined(MPI_MESSAGE_NULL)
typedef void *PyMPI_MPI_Message;
#define MPI_Message PyMPI_MPI_Message
#endif
#endif

#if (MPI_VERSION < 4) && !defined(PyMPI_HAVE_MPI_Session)
#if !defined(MPI_Session) && !defined(MPI_SESSION_NULL)
typedef void *PyMPI_MPI_Session;
#define MPI_Session PyMPI_MPI_Session
#endif
#endif

#if defined(MPI4PY_LIMITED_API)
#include "pycapi.h"
#else
#include "../../MPI_api.h"
#endif

static int import_mpi4py(void) {
  return import_mpi4py__MPI();
}
#endif /* MPI4PY_H */
```
The disadvantage we propagate mpi in python3Packages.mpi is that we made the clousure python3Packages.mpi large.
