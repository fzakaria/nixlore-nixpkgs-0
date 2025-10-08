From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Wed, 08 Oct 2025 08:34:08 +0000
Message-ID: <449436.rc2413049801@nixpkgs.nixlore.dev>
In-Reply-To: <449436.rc2412863982@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev> <449436.rc2412863982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#discussion_r2413049801
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -40,26 +42,35 @@ buildPythonPackage rec {
> [...]
> -    "demo/futures/test_futures.py"
> -  ];
>  
>    __darwinAllowLocalNetworking = true;
>  
>    # skip spawn related tests for openmpi implemention
>    # see https://github.com/mpi4py/mpi4py/issues/545#issuecomment-2343011460
>    env.MPI4PY_TEST_SPAWN = if mpi.pname == "openmpi" then 0 else 1;

No, we still need this line for openmpi.  Double-checked, yes we need this line, either using pytestCheckHook or using upstream's checkPhase.
