From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Mon, 15 Sep 2025 15:40:18 +0000
Message-ID: <440410.c3292817700@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3292817700
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann It’s unclear to me; are you okay with landing this? I would like to finish off https://github.com/NixOS/nixpkgs/pull/440976 and https://github.com/NixOS/nixpkgs/pull/440774 now that the LLVM drops have merged, but would prefer this to land first. I have been running with both of those on Darwin with my current test `staging` integration branch without issues, but I would rather have fewer GHCs to validate and fewer conditional patch code paths given the lack of a concrete policy or pragmatic reason it is valuable to keep around.

The 9.6.3 vs. 9.6.7 divergence may not be ideal, but considering 9.6.3 has known code generation issues I’ve run into while testing this stuff that 9.6.7 lacks, I think that’s more a downside of having to use the 9.6.3 binary distribution because of 9.10.1. When we move forward on https://github.com/NixOS/nixpkgs/pull/439323, that would be resolved, and we could use 9.6.7 consistently here.
