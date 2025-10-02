From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.10.1.1 -> 0.10.2
Date: Thu, 02 Oct 2025 09:54:03 +0000
Message-ID: <447722.c3360231718@nixpkgs.nixlore.dev>
In-Reply-To: <447722@nixpkgs.nixlore.dev>
References: <447722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447722#issuecomment-3360231718
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command to reproduce building with CUDA support from my fork, for reference:
```bash
nix-build \
  -I nixpkgs=https://github.com/daniel-fahey/nixpkgs/archive/fbc1629b8775a9eeb932f1b79d14fa973adb67ec.tar.gz \
  --expr 'with import <nixpkgs> { config = { allowUnfree = true; cudaSupport = true; }; }; python313Packages.vllm'
```
Edit: see [nixbuild.net failed build #4558385](https://nixbuild.net/builds/4558385?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg052n0wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFELGclgISJAgAEiCieb6rKk_bZ2C4v__ikaMAEoO7Dc_hTqHIWfz_ka95dxpApSWf20R0mwDxsKwqbkuDUb8r6MGQpwxJUpGvAlEqa6meo1iW1YoNbJvh4kWgHT0yma-12sDy2n0N_eGKoPrDCiIiCiDpCyudSmsH9v64M6vxUL2mW4v4o8C_fm-FyxEsb8H4Hw==) for derivation `0kxin9dzbsac40xpd7xlc5yfds2b0zah-python3.13-vllm-0.10.2.drv` (same error as earlier build above).
