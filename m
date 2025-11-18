From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Tue, 18 Nov 2025 23:20:51 +0000
Message-ID: <462034.c3549847173@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034#issuecomment-3549847173
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After refactoring `accumulateConstructorMetadata`, the performance overhead (CPU time) with aggressive dynamic switching enabled drop from 9%-10% to 6%-10%.

The refactoring makes the accumulated `extendDrvArgs` also do the `exclude` job. It saves the calculation steps when composing 2+ layers of extend-with-exclusion.

Unfortunately, the performance overhead *without* aggressive dynamic switching (just restructuring with `lib.extendMkDerivation` while preserving the one-time switching functionality) still has 4~6% performance overhead. (Slightly improved than before.)

I unrolled several call-time determined `{ fetchgit = ...; fetchzip = ...; }` pairs into two variables for performance gains. This contributes to about -1% CPU times in full evaluation.
