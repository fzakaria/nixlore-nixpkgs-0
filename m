From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: switch to extendMkDerivation
Date: Thu, 09 Jul 2026 03:08:43 +0000
Message-ID: <539137.c4921214270@nixpkgs.nixlore.dev>
In-Reply-To: <539137@nixpkgs.nixlore.dev>
References: <539137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539137#issuecomment-4921214270
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this is still a draft, it might be too early to review its implementation. Still, I would like to point out some part that would obviously be problematic should this PR be making "ready for review" as is.

1. Please try to separate nontrivial changes.
2. Unless strictly necessary, we should always defer tree-wide transition until settling down core changes.
3. Changes like this one should come with a compatibility layer to accommodate existing expressions.

To elaborate, if we create a staging PR to convert `bundlerApp` to use `stdenvNoCC.mkDerivation` (using `buildCommand` as `runCommand` does), we could then restructure it `lib.extendMkDerivation` with no rebuilds.

After those initial work, the `postInstall`-instead-of-`postBuild` PR would be much cleaner.

Note that the `postBuild` taken by `bundlerApp` is consumed by `buildEnv` by default. You would need to push a `buildEnv` argument renaming to change it.
