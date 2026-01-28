From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Wed, 28 Jan 2026 17:55:37 +0000
Message-ID: <478539.c3812890548@nixpkgs.nixlore.dev>
In-Reply-To: <478539@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#issuecomment-3812890548
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ConnorBaker Would you like some help with that? If you give me some more details about what you need I could take a look!

I'd love some help!

Most of the CUDA packages come from binary archives provided by NVIDIA (we call these "redists" because we found them at a URL with "redist" in the path, the presence of a "redistrib_<version>.json" manifest, and the LICENSE for some of them allowing redistribution). We have a generic `buildRedist` function we use to make packages from those binary archives, defined here: https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/buildRedist/default.nix.

Since availability of CUDA packages depends on platform, CUDA version, CUDA capabilities (think the type of GPU), and versions of dependencies, there's a lot of ways things can break (either when trying to patchelf the binary or at runtime). Making matters more complicated, NVIDIA does a fair amount of optimistic binary loading through dlopen calls at runtime, depending on the code path and the environment (e.g., CUDA version, CUDA capability, platform, etc.).

We try to fail early (during evaluation) when possible to avoid very expensive (time, space, and compute) builds that would fail or produce binaries things known to fail. To do that, we have two different attributes set through `passthru` by `buildRedist`: `brokenAssertions` and `platformAssertions`.

`brokenAssertions` is defined here:

https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/buildRedist/default.nix#L388-L425

and `platformAssertions` is defined here:

https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/buildRedist/default.nix#L427-L446

Then, in `meta`, `buildRedist` uses the final copies of those values to set `meta.broken` and `meta.badPlatforms`:

https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/buildRedist/default.nix#L455-L456

The helper functions produce the expected values, additionally printing out failed assertions through `builtins.traceVerbose`: https://github.com/NixOS/nixpkgs/blob/3f96296da66f5ecf3d8106c61281b823949a56c0/pkgs/development/cuda-modules/_cuda/lib/meta.nix.

As an example of how this is used, look at cuDNN, which uses `platformAssertions` to ensure it is only available for supported CUDA capabilities: https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/packages/cudnn.nix#L52-L104

I'd love to see how (or if) the current implementation of the problems RFC would address such a use case.

As an added bonus, I'd love to see the definition for `cudaPackages.backendStdenv` simplified: https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/backendStdenv/default.nix.

Beyond ensuring a compatible version of GCC (patched to use glibc/libstdc++ from the default stdenv) is available for NVCC, it also performs a fair amount of logic in determining the default set of CUDA capabilities for some version of CUDA as well as whether explicitly requested CUDA capabilities are valid for the given CUDA version. It doesn't make sense to attach these through `buildRedist` since it affects all CUDA packages, and causing evaluation of `backendStdenv` to fail also allows us to fail evaluation in the presence of incorrect configurations (since a number of the utilities in `cudaPackages.flags` are derived from `cudaPackages.backendStdenv`).
