From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl-gnulibs: use libmkl_gf_lp64.so.2, not libmkl_intel_lp64.so.2
Date: Wed, 23 Sep 2026 10:41:10 +0000
Message-ID: <566136.c5793368333@nixpkgs.nixlore.dev>
In-Reply-To: <566136@nixpkgs.nixlore.dev>
References: <566136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566136#issuecomment-5793368333
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @kilyanni for review as he (kindly) reviewed the related (and recently merged) https://github.com/NixOS/nixpkgs/pull/539283.

This really should have been part of that PR, but I only discovered this via the scipy test suite while rebuilding numpy/scipy on top of mkl-gnulibs.

FTR, I've tested that all of mkl-gnulibs tests and the numpy/scipy test suite passes with this change in place.

The recipe to build numpy/scipy with `mkl-gnulibs` is:

```  
  let
    pkgs = import ./. {};
    blas-mkl = pkgs.blas.override { blasProvider = pkgs.mkl-gnulibs; };
    lapack-mkl = pkgs.lapack.override { lapackProvider = pkgs.mkl-gnulibs; };
    numpy-mkl = pkgs.python3Packages.numpy.override { blas = blas-mkl; lapack = lapack-mkl; };
    scipy-mkl = pkgs.python3Packages.scipy.override {
      blas = blas-mkl; lapack = lapack-mkl; numpy = numpy-mkl;
    };
  in { inherit numpy-mkl scipy-mkl; }
```
