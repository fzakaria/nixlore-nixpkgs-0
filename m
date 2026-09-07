From: "danielwe" <danielwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: visidata
Date: Mon, 07 Sep 2026 12:46:01 +0000
Message-ID: <559848.c5570842701@nixpkgs.nixlore.dev>
In-Reply-To: <559848@nixpkgs.nixlore.dev>
References: <559848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559848#issuecomment-5570842701
X-GitHub-Login: danielwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, by removing `checkPhase` and replacing it with `preCheck`, which is never triggered, so tests are no longer run. Here's the relevant log output (from https://hydra.nixos.org/build/344944568/log):
```
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 3.4 in the output of the command /nix/store/7zam1ggcja3mwi3dac38x519a0byzhg9-visidata-3.4/bin/visidata --version
saul.pw/VisiData v3.4
Finished versionCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
```
Apparently, since it concludes there's no check phase to run, `preCheck` is also not triggered, and that's where test execution now lives (`bash dev/test.sh`).
