From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: disable tests
Date: Sat, 30 Aug 2025 09:41:56 +0000
Message-ID: <438288.c3239153127@nixpkgs.nixlore.dev>
In-Reply-To: <438288@nixpkgs.nixlore.dev>
References: <438288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438288#issuecomment-3239153127
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr respect the pytestCheck way when disabling spawn related tests. While https://github.com/NixOS/nixpkgs/pull/422871 use env variable MPI4PY_TEST_SPAWN to skip spawn related tests.

I would like to follow the official test CI in mpi4py repo in later pr
```
    - name: Test mpi4py (np=1)
      run:  mpiexec -n 1 python test/main.py -v
    - name: Test mpi4py (np=2)
      run:  mpiexec -n 2 python test/main.py -v -f -e spawn

    - name: Test mpi4py.futures (np=1)
      run:  mpiexec -n 1 python demo/futures/test_futures.py -v
    - name: Test mpi4py.futures (np=2)
      run:  mpiexec -n 2 python demo/futures/test_futures.py -v
```
Using official test script, we can 
1. cover the tests $nproc >= 2 while pytestCheckHook can't
2. fix build with mpich without disabling some tests

That's why i prefer env MPI4PY_TEST_SPAWN.
