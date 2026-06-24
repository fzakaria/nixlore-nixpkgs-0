From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.scikit-bio: reduce openmp threads during tests
Date: Wed, 24 Jun 2026 15:22:58 +0000
Message-ID: <534961.c4790866727@nixpkgs.nixlore.dev>
In-Reply-To: <534961@nixpkgs.nixlore.dev>
References: <534961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534961#issuecomment-4790866727
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that nix (the builder) itself sets `NIX_BUILD_CORES`, so referencing it in nix code somewhere in stdenv building doesn't work afaiui (https://github.com/NixOS/nix/blob/cb35ae61cf12bd156158a4bf3ab18e7d8d49c271/src/nix/nix-build/nix-build.cc#L562-L565). So any global solution will either be a setup hook being propagated around, or just setting `OMP_NUM_THREADS` in the same place we normalize `NIX_BUILD_CORES` (with maybe an optional escape hatch one can use in nix).
