From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 17:05:17 +0000
Message-ID: <440273.c3263910555@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#issuecomment-3263910555
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice to see some of the ugly conditionals disappear (e.g. from #347887 and #348568 🤐)!

I do appreciate the effort to get those unified with the rest of the LLVM builds :) But it also definitely exposed how much divergence there was across our wide version range, so I’m happy for the packaging to get a lot less tangled. (Though some of it could have been resolved by just eating rebuilds, of course, but there’s still essential stuff around build system differences and tons of patches that is satisfying to drop.)

> * [54d5587](https://github.com/NixOS/nixpkgs/commit/54d55876a456180a837ca467b6f6124e199cab15) seems to prematurely remove some patches that belong in the LLVM 15 removal commit.

You’re right. `getVersionFile` has even worse semantics than I thought. I thought that if there are entries in `common/patches.nix` then it only looks at those, and only otherwise it falls back to looking in the versioned directory directly. But actually any omitted range falls back to a version‐specific directory, and this is seemingly used *only* for LLVM 15. WTF? I will fix this.

I think the whole patching machinery should probably be done differently. I have ideas for that, but I need a break from looking at this stuff first.
