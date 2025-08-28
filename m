From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Thu, 28 Aug 2025 07:01:08 +0000
Message-ID: <427145.c3232200106@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3232200106
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with depending on `staging-next` is, that we'd need to merge `staging-next` back into `haskell-updates` as well. But depending on the timing of `staging-next`, that means we might need to rebuild the world while iterating on `haskell-updates` again. That's what we're trying to avoid.

> If the total rebuilds _including_ `haskellPackages.*` won't be huge, it might be not too hard, but it will still need some coordination either way (a bit annoying to sync the workflows, I'd say), as merging both to master around the same time wouldn't be great.

The concern here is, that once we merge both to master at the same time, the `haskell-updates` stuff basically needs to be rebuilt on master again, correct?

In terms of numbers, haskellPackages will be 7.4k per Linux system. Not sure about darwin, but let's say that's roughly the same, then we're looking at slightly below 30k overall. All rebuilds included, we're looking at 34k. So there's not much room to lower these numbers anymore, I think.

If "merging haskell-updates to master" means we need to coordinate with staging-next - then I guess we will have to do that. Having another item in our checklist before merge shouldn't be a problem, we get a lot of value in return, imho. You'll just have to tell us what is acceptable and what is not - you have all the insight into the process.
