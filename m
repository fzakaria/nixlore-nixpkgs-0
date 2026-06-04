From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Thu, 04 Jun 2026 13:18:34 +0000
Message-ID: <521260.c4622508007@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4622508007
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann regarding liquid* packages failures here: they are all due to an issue with `store` described here: 

- https://github.com/mgsloan/store/pull/184

There's a `nixpkgs` PR that, among other things, contains a fix for those: 

- #520243

but I understand there are issues with that PR (also it mentions ghc910, which it shouldn't, it's purely a ghc912+ problem). Fortunately, the PR has a set of commits, one of which addresses the `store` problem exclusively (https://github.com/NixOS/nixpkgs/pull/520243/changes/d80940ff38c7849af7059d7933878858b7672769). May it be worth trying to cherry-pick that commit, maybe? There's another store-related fix there, though (https://github.com/NixOS/nixpkgs/pull/520243/changes/4bc32011b1e23537620ccb9e0be408894b8c7308). Overall, it may be worthwhile considering #520243 as a whole: it looks fairly comprehensive, and I'm not sure I'll have time to do so much plumbing in the coming days.
