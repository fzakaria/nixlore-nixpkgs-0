From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixVersions.latest: setting `cudaSupport = true` causes rebuild of nix
Date: Mon, 08 Dec 2025 15:00:57 +0000
Message-ID: <468947.c3627342312@nixpkgs.nixlore.dev>
In-Reply-To: <468947@nixpkgs.nixlore.dev>
References: <468947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468947#issuecomment-3627342312
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix depends on `hwloc` which does depend on `cudaSupport`.

I agree that projects which don't leverage CUDA shouldn't pull in CUDA-enabled versions of packages... but that very easily leads to diamond dependencies when multiple libraries (some of which might use CUDA) pull in differently-configured instances of the same library. That's part of the reason CUDA support is configured globally -- with Nixpkgs as it is architected currently, there's no easy way to prevent that from happening or detecting it.

My suggestion is to either retrieve the packages you need with CUDA support explicitly through `pkgsCuda` or `pkgsForCudaArch` or to override the Nix expression and provide it with a version of `hwloc` with CUDA support explicitly disabled.
