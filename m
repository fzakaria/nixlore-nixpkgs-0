From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Wed, 22 Jul 2026 09:53:21 +0000
Message-ID: <540913.c5044400705@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#issuecomment-5044400705
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@agarmu @caass That is to be expected as GHC's code generation is not deterministic (at least not 9.10.3), so no Haskell packages can be reproduced at the moment (with `--check`). However, I would be surprised if Cabal's flag detection is nondeterministic.

But given your comment above, I guess we should add the test but no other code changes and see what happens on Hydra. If something is still weird with flags, the build will fail at least.
