From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Wed, 24 Sep 2025 03:44:41 +0000
Message-ID: <437723.c3326346600@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3326346600
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something weird was going on with `clang*Stdenv` being unavailable in the `pkgs` attribute provided to `backendStdenv.nix` on Darwin (causing eval in CI to fail). Updated the way `backendStdenv.nix` selects a `stdenv` and a fallback in case we're on an unsupported platform (e.g., Darwin).
