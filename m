From: "Noir01" <Noir01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_opencilk: init at 19.1.7 (OpenCilk v3.0)
Date: Thu, 26 Feb 2026 17:51:37 +0000
Message-ID: <494221.c3968215522@nixpkgs.nixlore.dev>
In-Reply-To: <494221@nixpkgs.nixlore.dev>
References: <494221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494221#issuecomment-3968215522
X-GitHub-Login: Noir01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair. I can try and rework this to use overrides instead. What would be the canonical way of doing something like this?

The main things OpenCilk needs on top of stock LLVM are:
- A different monorepo source (assembled from three different repos via `runCommand`)
- Two additional packages (`cheetah` and `cilktools`)
- Merging `cheetah`'s libs and headers into clang wrapper's resource root so `-fopencilk` can find the runtime

I also think that the `? passthru` guards in this PR will be needed in the future, since currently overriding `monorepoSrc` with `runCommand` breaks other sub-packages (`bolt`, `lld`, `mlir`, `openmp`) that do `inherit (monorepoSrc) passthru` since `runCommand` doesn't have `passthru`.
