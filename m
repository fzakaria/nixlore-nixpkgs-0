From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.scikit-bio: reduce openmp threads during tests
Date: Wed, 24 Jun 2026 15:57:06 +0000
Message-ID: <534961.c4791211057@nixpkgs.nixlore.dev>
In-Reply-To: <534961@nixpkgs.nixlore.dev>
References: <534961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534961#issuecomment-4791211057
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[grepping for `OMP_NUM_THREADS`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+OMP_NUM_THREADS+lang%3Anix+path%3Apkgs&type=code) reveals a few other places that do similar things. Most set either 1 (most common) or 2 threads, or picking `NIX_BUILD_CORES` (rarest). The exceptions seem to be pixman, numpy and scipy.

pixman limits threads to a ludicrous 184, and uses `NIX_BUILD_CORES` otherwise:
https://github.com/NixOS/nixpkgs/blob/b28538e3ec0b3776e8c0deeaeb84332f430df5e0/pkgs/by-name/pi/pixman/package.nix#L66

numpy, like pixman, uses `NIX_BUILD_CORES` but caps at 64.

scipy uses a quarter of the `NIX_BUILD_CORES`:
https://github.com/NixOS/nixpkgs/blob/b28538e3ec0b3776e8c0deeaeb84332f430df5e0/pkgs/development/python-modules/scipy/default.nix#L193-L196

It may be sensible to set a global default of 1 or 2, but allow overriding for things where that is known to be painfully slow.

Still, probably an off-topic discussion for the proposed changes here as a quick fix. And global fix would be an stdenv rebuild and couldn't ever work as the quick bandaid that is needed.
