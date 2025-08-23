From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-08-10
Date: Sat, 23 Aug 2025 21:34:37 +0000
Message-ID: <432489.c3217426830@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489#issuecomment-3217426830
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

legacyPackages.aarch64-darwin.adios2 failed with a cmake fortran flag test
```
-- Performing Test ADIOS2_USE_Fortran_flag_argument_mismatch
-- Performing Test ADIOS2_USE_Fortran_flag_argument_mismatch - Failed
```
See https://hydra.nixos.org/build/304577995/nixlog/1

The related cmake source writes
```
  include(CheckFortranCompilerFlag)
  check_fortran_compiler_flag("-fallow-argument-mismatch" ADIOS2_USE_Fortran_flag_argument_mismatch)
```
No idea why the test failed on darwin with this staging cycle.

BTW, force use of -DADIOS2_USE_Fortran_flag_argument_mismatch=ON do fix build of adios2 on darwin.
