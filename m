From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Thu, 01 Oct 2026 07:56:45 +0000
Message-ID: <562330.c5927250870@nixpkgs.nixlore.dev>
In-Reply-To: <562330@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#issuecomment-5927250870
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gcc 16 failure in kineto is HIP's fault rather than kineto's: `hip/amd_detail/host_defines.h` defines `__noinline__` as an empty macro for host compilers, and libstdc++ 16.2 started using `[[__gnu__::__noinline__]]` in `<format>`. Upstream issue: ROCm/rocm-systems#9897.

I've fixed it at the source in `rocmPackages.clr` in #568812 (upstream: ROCm/rocm-systems#12596). With that patch plus this PR's aotriton bump and shebang fix, `pkgsRocm.python3Packages.torch` builds with the default gcc 16 stdenv and kineto unchanged (tested with `clr.localGpuTargets = [ "gfx90a" ]`), so the `gcc15Stdenv` pin here can be dropped once #568812 lands.
