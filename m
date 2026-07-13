From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plan for merging coqPackages and rocqPackages.
Date: Mon, 13 Jul 2026 15:00:35 +0000
Message-ID: <537813.c4959359880@nixpkgs.nixlore.dev>
In-Reply-To: <537813@nixpkgs.nixlore.dev>
References: <537813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537813#issuecomment-4959359880
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! The first step of the plan has been implemented and merged with https://github.com/NixOS/nixpkgs/pull/537856. One thing that this should now allow is to consolidate the derivations that exist in both `coq-modules/` and `rocq-modules/` into a single derivation that works for both.

I don't know about `extendMkDerivation` so I think that migrating `mkRocqDerivation` to it could be explored in parallel by @stepbrobd (should be easier to do now that most of the duplicated code has been removed). Note that the piece of duplicated code that I didn't manage to remove yet (and I would be happy if this was done by someone else) is precisely this `coq/extra-lib.nix` / `rocq/extra-lib.nix` stuff.
