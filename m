From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 21 Jul 2026 09:03:26 +0000
Message-ID: <498040.c5032097394@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-5032097394
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone, first of all, thanks for the immense work that is going into this PR.

I have tried to use the branch with `cudaSupport = true` and I encountered a few build issues - two regarding python dependencies missing for `flashinfer` and `outlines` and then SHA mismatches for `DeepGEMM` and `MSA`.

- `flashinfer 0.6.4`: runtime has dependency `requests` missing.
- `outlines 1.2.12`: runtime has dependency `pillow` missing.
- DeepGEMM `891d57b…`: expected `sha256-sQM8…`, got `sha256-xbgkpM…`.
- MSA `fee7831…`: expected `sha256-4yNoY…`, got `sha256-ctH/2…`.

The default non-CUDA `nix shell …#vllm` worked; these failures appeared when rebuilding the CUDA-enabled package set from source.

It might be my setup that brought these breakages but I wanted to report them anyhow.
