From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.warp-lang: 1.9.0 -> 1.9.1, fix build
Date: Wed, 29 Oct 2025 09:10:08 +0000
Message-ID: <456471.c3460491484@nixpkgs.nixlore.dev>
In-Reply-To: <456471@nixpkgs.nixlore.dev>
References: <456471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456471#issuecomment-3460491484
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker Hi! Could you please take a look at why I’m running into this error?

```sh
> NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#python3Packages.warp-lang.passthru.tests.cuda.cudaOnly

error: Package ‘cuda12.8-cuda_nvcc-12.8.93’ in /nix/store/r5pa0cg7psiqm1whgwwwswzspsg82zcl-source/pkgs/development/cuda-modules/packages/cuda_nvcc.nix:174 is marked as broken, refusing to evaluate.
```

I suspect it might be caused by the following code, but I’m not sure why `pkgsLLVM` is being used on an `x86_64-linux` machine:

https://github.com/NixOS/nixpkgs/blob/038f97cafc9281b42bb6a6e045b72192dc1df341/pkgs/development/cuda-modules/packages/cuda_nvcc.nix#L156-L171
