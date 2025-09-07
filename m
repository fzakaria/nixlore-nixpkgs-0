From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: fails to build
Date: Sun, 07 Sep 2025 19:41:59 +0000
Message-ID: <440210.c3263997684@nixpkgs.nixlore.dev>
In-Reply-To: <440210@nixpkgs.nixlore.dev>
References: <440210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440210#issuecomment-3263997684
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a reminder, forcing `cudaSupport` for a package does not recursively force `cudaSupport` for dependencies. The *only* way to ensure a package and all its dependencies are built with CUDA support enabled is to configure Nixpkgs with `cudaSupport` -- the aliases `pkgsCuda` and `pkgsForCudaArch` do this.

I suppose it's fine to add Firefox to the packages we build on the community Hydra, but I'm unaware of what tests we have to ensure the CUDA support actually works.
