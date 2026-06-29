From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: don't set default nvcc arch flags
Date: Mon, 29 Jun 2026 17:17:41 +0000
Message-ID: <536525.c4835191763@nixpkgs.nixlore.dev>
In-Reply-To: <536525@nixpkgs.nixlore.dev>
References: <536525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536525#issuecomment-4835191763
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work:

```nix
cmakeFlags = ... ++ [ (lib.cmakeFeature "CUDA_ARCH_LIST" (builtins.toString cudaPackages.flags.cudaCapabilities) ]
```

(use `cudaPackages.flags.cudaCapabilities` instead of `config.cudaCapabilities` because the default set of capabilities depends on the version of the CUDA package set being used and so can't be populated as a global default value; also the order of resolution of `config` in the fixed point is odd).

CUDA architectures should always be provided to the build system when CUDA support is enabled.
