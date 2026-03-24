From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 24 Mar 2026 10:07:52 +0000
Message-ID: <497946.c4116929491@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4116929491
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nadja-y Thanks for the reply! I had not realized those aspects in my suggestion to the buildPhase script, and you are correct to point out that my suggestions are too narrow. With your setup that doesn't build the `:static` targets, it seems to me like there is no point to even package mathlib in this way as it cannot be consumed without recompiling. My goal is that `buildLakePackage` would produce the required artifacts for the dependencies so that the building the project with lake and interacting with the code doesn't need to build the dependencies (this is what my suggestion changes accomplished although not very elegantly). Do you share this goal as well?

Building the `:static` target is backend-agnostic as far as I am aware, so in the future when the LLVM backend is ready, building the `:static` target would produce the LLVM objects instead. My comments took only the current C backend into account which I agree is too narrow.

I do undestand your concern on the store size, so my suggestion is to split the output of `buildLakePackage` in two:
- `out`: contains the olean files, source, etc. (this is what your builder produces right now.)
- `static`: is the "complete package root that Lake can use directly", i.e. what's required to set up via `package-overrides.json` so that `lake build` can reuse all build artifacts. This is what your builder is missing.

With this design, a pure library chain (e.g. batteries which is imported by mathlib) works only with the oleans, so it only needs to current `out` output, whereas the `static` output would be used by a development shell/workflow. Without it, lake would attempt to build the missing native objects into the nix store (as the `package-overrides.json` points there) which would fail.

With the help of AI I have implemented this split in [this commit to my fork of your PR](https://github.com/xhalo32/nixpkgs/commit/60759a877a2999df89e233dad66e3450d8d50e97). Please check it and consider if it's something we should already integrate to this PR or perhaps take another approach at the problem.

---

I totally agree that a community overlay would be a better place to provide the shell integration. The passthrough I suggested is out of place. I have some preliminary work done for an overlay that adds the `package.devShell`.

I have moved the dev shell to an overlay in my [test repository](https://github.com/xhalo32/nixpkgs-lean-test/commit/55dbd7725338f14bfa3c0b2d3ee6bb992de34d8f) and the user experience is exactly what I'm looking for: entering the development shell builds the dependency `leanPackages.batteries` and configures the local `.lake` directory so that the `package-overrides.json` points to the `static` output of `batteries`.

To be honest the current setup by @nadja-y  is also good enough and further improvements (like the `static` output) can be made in later PRs.
