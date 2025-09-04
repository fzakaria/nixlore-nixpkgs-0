From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Thu, 04 Sep 2025 17:42:40 +0000
Message-ID: <437208.c3254819386@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3254819386
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, re erring on the side of not rebuilding: you can have a zero‐package‐rebuild PR (well, few‐package‐rebuild, we do have the Darwin builder or whatever that builds a NixOS system) that rebuilds all NixOS tests, e.g. changing something inside a NixOS derivation. Those should also be batched, because rebuilding every NixOS system will also rebuild every test. So `staging-nixos` really does feel like the most correct name so far to me.

But that's precisely the argument *against* naming it "staging". It will look like "no rebuilds", so people will assume "ah, staging doesn't apply".

The point I made was: A PR that rebuilds 5k+ regular packages *and* all NixOS tests, should *still* go to regular staging and *not* to `kernel-updates`. If the name is `staging-nixos`, you might be mislead to think "ah, cool, this branch is the right one for this case", which is untrue.

Anyway - I don't think we will make any more progress in this discussion. Somebody will just have to make a decision.
