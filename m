From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Sat, 11 Oct 2025 17:34:46 +0000
Message-ID: <429821.c3393532157@nixpkgs.nixlore.dev>
In-Reply-To: <429821@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#issuecomment-3393532157
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems these are the packages I'll need to add in order to support flash-attn:

Yep, I had to package those as well.

> But when trying to build cuda-bindings on top of that, I run into problems with RuntimeError: Environment variable CUDA_HOME or CUDA_PATH is not set. Looking at the nix expressions I do not feel confident to diagnose what's going on here, or how best to fix it.

How are you building the packages? That is, what are you doing in the way of Nixpkgs configuration?

> Moreover, looking at the nix expressions for cuda-bindings, cuda-python, cutlass, and flash-attn, there is a fair amount of hacks, patches, and TODO comments, maybe indicating to me that there remains some work before this is in an upstreamable condition?

Most of the comments I see in those expressions are notes about why various things were done or things to investigate in the future, with TODOs mostly being about adding tests.

There's fairly tight coupling between these components (as well as CUDA version) and none of them are easy to package (well, except maybe cutlass). The build systems can also change drastically between versions and most of the code is not... great.

The difficulty with lack of tests/GPU testers/frequent breakage by version bumps or dependencies changing/no caching or builds by Hydra also complicates matters.

Another difficulty is of course supporting every version of CUDA offered in-tree, which either requires separate derivations or careful guarding of patches to allow for expression re-use. There's a brutal cartesian product of platform (linux-x86_64, linux-sbsa, linux-aarch64, etc.), capability (sm_87, sm_90, sm_90a, etc.), CUDA version, and Python version to be supported. It's mostly going to be best-effort, but we should support whatever is available in-tree when possible.

> (I also don't know if picking out the parts I need for flash-attn is at all the appropriate way to approach this problem, I might be missing some deeper refactoring in some central components?)

I mean, that's the approach I've taken.

> What is the current state of your cuda-packages work, and is there anything we can do to help upstream it?

Currently trying to get parts of it upstreamed in #437723. Unfortunately nothing relating to this PR.

The CUDA team is finally starting to get infrastructure up to build (and even test!) some packages (https://nixos-cuda.org), but the amount of compute and infrastructure we need to just maintain existing packages is far more than we have currently, let alone what's necessary for additional things.

Generally speaking, we need people with deep Nix, CMake, and Python experience with a willingness to decipher obtuse documentation (and sometimes conflicting) compatibility matrices. More than that, we need institutional funding
