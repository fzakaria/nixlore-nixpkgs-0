From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Tue, 16 Sep 2025 18:52:40 +0000
Message-ID: <429821.c3299959316@nixpkgs.nixlore.dev>
In-Reply-To: <429821@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#issuecomment-3299959316
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Take a look at https://github.com/ConnorBaker/cuda-packages/blob/main/pkgs/development/python-modules/flash-attn/default.nix; it’s using a slightly different setup for CUDA (for example, I’ve packaged CUTLASS there) but it might help clean up the derivation.

Thank you! I'm taking your work as a better starting point for upstreaming this. However, I'm running into problems getting your packages to build on current `master`:

It seems these are the packages I'll need to add in order to support flash-attn:
- flash-attn depends on cutlass
- cutlass depends on cuda-python
- cuda-python depends on cuda-bindings
- cuda-bindings depends on pyclibrary
- (there are probably more missing deps that nix has not yet told me about)

I can get pyclibrary to build, and there's even a new upstream release which I can build without problems.

But when trying to build cuda-bindings on top of that, I run into problems with `RuntimeError: Environment variable CUDA_HOME or CUDA_PATH is not set`. Looking at the nix expressions I do not feel confident to diagnose what's going on here, or how best to fix it.

Moreover, looking at the nix expressions for cuda-bindings, cuda-python, cutlass, and flash-attn, there is a fair amount of hacks, patches, and `TODO` comments, maybe indicating to me that there remains some work before this is in an upstreamable condition?

(I also don't know if picking out the parts I need for flash-attn is at all the appropriate way to approach this problem, I might be missing some deeper refactoring in some central components?)

What is the current state of your cuda-packages work, and is there anything we can do to help upstream it?
