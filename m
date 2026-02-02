From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparsePackages: init at 7.12.1
Date: Mon, 02 Feb 2026 19:52:41 +0000
Message-ID: <486083.rc2755939677@nixpkgs.nixlore.dev>
In-Reply-To: <486083@nixpkgs.nixlore.dev>
References: <486083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486083#discussion_r2755939677
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/mk-suitesparse-derivation.nix b/pkgs/development/libraries/science/math/suitesparse/mk-suitesparse-derivation.nix

Fortran is needed to decided the Fortran2C binding interface when calling routines in blas/lapack.
This is not neccessary on linux/macos, the default SUITESPARSE_C_TO_FORTRAN is correct as we always compile openblas with gfortran on linux/darwin.

Another use case of fortran compiler live in package amd. See https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/9759b8c7538ecc92f9aa76b19fbf3f266432d113/AMD/CMakeLists.txt#L78. However, routines in amd.f amdbar.f did not expose an interface in header  https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/9759b8c7538ecc92f9aa76b19fbf3f266432d113/AMD/Include/amd.h#L30. they are kept for historic reason.

Some demos might need the fortran compiler but this is not our case "-DSUITESPARSE_DEMOS=OFF"
