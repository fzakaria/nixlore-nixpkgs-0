From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] suitesparse: 7.10.0 -> 7.14.1
Date: Sat, 31 Jan 2026 16:35:40 +0000
Message-ID: <485208.rc2749723194@nixpkgs.nixlore.dev>
In-Reply-To: <485208.rc2748836903@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev> <485208.rc2748836903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208#discussion_r2749723194
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix

On macos the default is to use Accelerate, however this is inconsistent with previous suitesparse-5.3 as it link to openblas (new suitesparse linked to accel might cause test failure regression for downstream consumer). There is discussion about if we should use accel or openblas in some numeric libraries. e.g. scipy on darwin https://github.com/NixOS/nixpkgs/pull/455057.

I would also prefer using accelerate if the benchmark win. And i would like this to be a systemwide change in nixpkgs: in nixpkgs blas/lapack is the wrapper of backend blasprovider openblas/mkl, Is it possible we make a wrapper for accelerate. (Just vision, not request for change)
For cmake project, we definitely need not the wrapper, just set blas = null if stdenv.hostPlatform.isDarwin.
For project using pkg-config, a wrapper for accelerate backend is needed.
