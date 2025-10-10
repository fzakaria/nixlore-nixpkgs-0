From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Fri, 10 Oct 2025 23:08:32 +0000
Message-ID: <449436.c3392541100@nixpkgs.nixlore.dev>
In-Reply-To: <449436@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#issuecomment-3392541100
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

leagacyPackages.aarch64-darwin.python313Packages.mpi4py build failed on hydra
```
> hydra-check python313Packages.mpi4py -a "aarch64-darwin"
Build Status for python313Packages.mpi4py.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.mpi4py.aarch64-darwin
✖ (Failed)     python3.13-mpi4py-4.1.0  2025-10-10  https://hydra.nixos.org/build/309938784
✔              python3.13-mpi4py-4.1.0  2025-10-07  https://hydra.nixos.org/build/309140449
```
However i can build it on aarch64-darwin locally either with sandbox enabled or disabled.

The failed test testJoin live in test/test_dynproc will run only when MPI.COMM_WORLD.Get_size>=2, that's why the test did not fail with previous pytestCheckHook but now failed with `mpiexec -n 2`.

The traceback
```
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.13-mpi4py-4.1.0.drv-0/source/test/test_dynproc.py", line 167, in testJoin
    addrinfo = socket.getaddrinfo(host, None, type=socket.SOCK_STREAM)
  File "/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/lib/python3.13/socket.py", line 977, in getaddrinfo
    for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
               ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known
```
imply we are missing hostname in sandbox environment.
