From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudnn-frontend: build fails
Date: Sat, 25 Jul 2026 08:03:27 +0000
Message-ID: <544701.c5077624077@nixpkgs.nixlore.dev>
In-Reply-To: <544701@nixpkgs.nixlore.dev>
References: <544701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544701#issuecomment-5077624077
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samiser thank you. applying your patch allowed me to rebuild my system without errors!

I downloaded the `setup-cuda-hook.sh` script from the master branch, added the 4 lines from your patch and used the following overlay to rebuild (basically a copy-paste of `package.nix`):
```nix
{ lib, ... }:

final: prev: {
  cudaPackages = prev.cudaPackages.overrideScope (
    cFinal: cPrev: {
      setupCudaHook = cPrev.pkgs.makeSetupHook {
        name = "setup-cuda-hook";

        substitutions.setupCudaHook = placeholder "out";

        # Required in addition to ccRoot as otherwise bin/gcc is looked up
        # when building CMakeCUDACompilerId.cu
        substitutions.ccFullPath = "${cPrev.backendStdenv.cc}/bin/${cPrev.backendStdenv.cc.targetPrefix}c++";

        meta.license = lib.licenses.mit;
      } ./setup-cuda-hook.sh;
    }
  );
}
```
