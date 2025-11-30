From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sun, 30 Nov 2025 12:17:36 +0000
Message-ID: <445672.r3521246889@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#pullrequestreview-3521246889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked through this PR and rebased. Here are some notes on what I did and noticed:
- I rebased the branch on very latest haskell-updates, which I bumped hackage on ~~today~~ yesterday.
- The last commit was to bump `iserv-proxy` - I squashed that into the first commit and also adjusted the version number with the correct unstable date.
- At the first commit, I can build `iserv-proxy` for GHC 9.8, 9.10 and 9.12 - which seems reasonable: The default version + one version in both directions. I can't build `iserv-proxy` for GHC 9.4, GHC 9.6 or GHC HEAD, the latter fails somewhere in the dependencies.
- The second commit contained changes specifically for GHC 9.6 and libiserv. But `iserv-proxy` does not build with or without these changes for GHC 9.6, so I backed these out and put them into a fixup to look at later, if at all. We can be happy to be able to do this for GHC 9.8+, I think.
- The second commit also contained changes to use the external interpreter for test suites. This contained the following line `exec ${if (isCross && crossSupport.canCheck) then "node" else crossSupport.emulator} "$@"`. This seems wrong, because why should we always use `node` when in a cross setting - and if not fallback to the cross emulator? I think the condition should rather be on `isGhcjs` or so? I removed this for now, to reduce scope a bit - and to prevent rebuild of the default non-cross compiler. This can be introduced in a follow up again, to enable testing with the external interpreter - let's focus on TH as the first step. I kept the relevant changes as a fixup commit for future reference.
- With the second commit, I am able to build `th-orphans`, which was not possible in any cross setting before:
  - aarch64 -> x86_64 (gnu)
  - aarch64 -> x86_64 (musl)
  - x86_64 -> aarch64 (gnu)
  - (did not test musl for x86 -> aarch64)
- Notably the things that didn't work on the second commit were:
  - `pkgsStatic` - which failed with `error: Dynamic loading not supported` - I believe this is fixed by the third commit, but the conditions (`android || musl`) seem wrong. I think this should be conditioned on `isStatic`.
  - aarch64-darwin fails to build the compiler. Haven't looked deeper into that, yet.
  - `pkgsCross.aarch64-android-prebuilt` failed with: `qemu-aarch64: Could not open '/system/bin/linker64': No such file or directory`.

---

I just pushed my current state. I will let some builds finish and then plan to push *the first few commits* to haskell-updates already, but not merge the full PR, yet. We can then iterate on the remaining commits, where I still have question marks for me.
