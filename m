From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: fix build on darwin
Date: Sat, 08 Aug 2026 17:39:02 +0000
Message-ID: <550476.rc3741221800@nixpkgs.nixlore.dev>
In-Reply-To: <550476.patch.b0f2f7c9502f@nixpkgs.nixlore.dev>
References: <550476@nixpkgs.nixlore.dev> <550476.patch.b0f2f7c9502f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550476#discussion_r3741221800
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -54,13 +55,14 @@ buildPythonPackage rec {
> [...]
>    checkPhase = ''
>      runHook preCheck
>  
>      echo 'Testing mpi4py (np=1)'
>      mpiexec -n 1 python test/main.py -v
>      echo 'Testing mpi4py (np=2)'
> -    mpiexec -n 2 python test/main.py -v -f -e spawn
> +    mpiexec -n 2 python test/main.py -v -f -e spawn${lib.optionalString stdenv.hostPlatform.isDarwin " -x test_dynproc.TestDPM.testJoin"}

```suggestion
    mpiexec -n 2 python test/main.py -v -f -e spawn${map (test: " -x ${test}") disabledTests}
```
