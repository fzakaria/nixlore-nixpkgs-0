From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Mon, 21 Jul 2025 13:50:20 +0000
Message-ID: <427145.c3096870906@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3096870906
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think up until somewhere around 24.11 branch-off, we still based `haskell-updates` on `master` and also merged it back into that branch. This didn't work well, because these merges induced huge rebuilds, for example for everything using `shellcheck` (but I think there were others, too).

For historical context, in the olden days (before 2020-ish), we did not really care about rebuilds (or no one complained for a long time). A merge of haskell-updates would cause a rebuild of ~15000 jobs since the haskell-updates jobset would only populate the cache of x86_64-linux (funnily enough just like it is at the moment, though staging-next will take care of filling the cache). We subsequently fixed this, adding the 4 major platforms to the haskell-updates jobset.

The issue with shellcheck and pandoc causing these big rebuilds is relatively recent. The rebuild caused by haskell-updates used to be pretty much exactly the number of Haskell packages times the four platforms plus a few leaf packages. Consequently, we were able to build pretty much everything in haskell-updates with “just” 20k-25k jobs in total. This wouldn't work anymore since we'd make haskell-updates staging-next, effectively.
