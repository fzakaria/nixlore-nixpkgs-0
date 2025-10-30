From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 14:54:47 +0000
Message-ID: <456928.c3468439801@nixpkgs.nixlore.dev>
In-Reply-To: <456928@nixpkgs.nixlore.dev>
References: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3468439801
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilds only happen because upstream doesn't have permission to redistribute `patchelf`-ed NVIDIA binaries: I've been pushing for the last two years to try to make that happen. I suggest trying Flox's binary cache since they do have permission.

If you don't want all your package to be built with CUDA support and only want *specific* packages built with CUDA support, don't set `config.cudaSupport` in your instantiation of Nixpkgs and retrieve those packages from [`pkgsCuda`](https://nixos.org/manual/nixpkgs/stable/#cuda-nixpkgs-cuda-variants).

For what it's worth, the deep override mechanism I need to ensure closure coherency is the same one users would need to produce a Firefox build not relying on CUDA.
