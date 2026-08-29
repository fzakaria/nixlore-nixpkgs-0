From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendMkDerivation: provide cumulation attribute and optimise
Date: Sat, 29 Aug 2026 06:15:41 +0000
Message-ID: <556984.c5460764331@nixpkgs.nixlore.dev>
In-Reply-To: <556984@nixpkgs.nixlore.dev>
References: <556984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556984#issuecomment-5460764331
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsure about this. Mutli-layered extendMkDerivation is uncommon in-tree. If you take a look at the eval stats, they primarily get worse, and I expect the only improvements to be from the initial few commits.

Ah, yes. Only 3+ layered extendMkDerivation would call `__functor` more than once. 

My local synthesized benchmark specifically targets 3-layered extendMkDerivation cases.

> If we instead did this with another function (`reExtendMkDerivation`), then it would be usable in key places without causing regressions for single extensions.

I make `extendMkDerivation` accept an optional argument `useCumulation` to decide whether to use the immediate definition or the cumulated definition.
It defaults to `constructDrv ? constructDrv.constructDrv.constructDrv`, ensuring that it becomes true iff the result is constructed with 3+ `extendMkDerivation`.

`lib.extendMkDerivation` still provides the `cumulated` attributes even when `useCumulation` is false.
The performance is not affected as long as the `__functor` remains the same.
