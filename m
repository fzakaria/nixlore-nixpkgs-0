From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Fri, 04 Sep 2026 23:08:33 +0000
Message-ID: <550208.c5547481010@nixpkgs.nixlore.dev>
In-Reply-To: <550208@nixpkgs.nixlore.dev>
References: <550208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550208#issuecomment-5547481010
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 hi, sorry about latency, them are crazy times... we had concluded we should've probably merged your patch right away and then pushed for reverting and reworking compound licenses after the fact, but then everyone got distracted by a 1000 other urgent things. Apologies.

Pre-merge check:

`
$ nix eval -I nixpkgs=flake:github:SuperSandro2000/nixpkgs/cuda-license -f "<nixpkgs>" --arg config '{ pkgs, ... }: { allowUnfreePredicate = pkgs._cuda.lib.allowUnfreeCudaPredicate; }' cudaPackages.cuda_nvcc
«derivation /nix/store/nmwccpzdf933kc8pwyqq8g8x5czglwcx-cuda12.9-cuda_nvcc-12.9.86.drv»
`

PS To anyone else reading: `_cuda` attribute is private, every name (including the predicate) subject to change, semantics subject to change, the `mkCudaPackages` subject to change/disappearance, etc, etc, etc
