From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: fix build on darwin
Date: Sat, 08 Aug 2026 17:34:13 +0000
Message-ID: <550476.rc3741213069@nixpkgs.nixlore.dev>
In-Reply-To: <550476.patch.b0f2f7c9502f@nixpkgs.nixlore.dev>
References: <550476@nixpkgs.nixlore.dev> <550476.patch.b0f2f7c9502f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550476#discussion_r3741213069
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -54,13 +55,14 @@ buildPythonPackage rec {
>  
>    # follow upstream's checkPhase
>    # see https://github.com/mpi4py/mpi4py/blob/4.1.0/.github/workflows/ci-test.yml#L92-L95
> +  # testJoin calls socket.getaddrinfo(socket.gethostname(), ...)

This would be nicer IMO:

```suggestion
  disabledTests = [
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # testJoin calls socket.getaddrinfo(socket.gethostname(), ...)
   "test_dynproc.TestDPM.testJoin"
  ];
```
