From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Thu, 18 Sep 2025 14:27:57 +0000
Message-ID: <440410.c3307776522@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3307776522
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had the time to review the relationship of this PR to the other ones by emily again.

Overall, I do dislike this change, but I suppose there is not much risk involved since the source built GHCs tend to be very reliable. (I.e. I'm not concerned whether 9.6.7 and 9.6.3 produce the same result, but rather whether one may regress in the future, but not the other. For example, we may not immediately notice that 9.6.7 can't bootstrap 9.10.4 when 9.6.3 can.) Given that the bootstrap path with 9.6.7 is restricted to Darwin, I suppose it's whatever since we would see the failure eventually.

Don't you think that it's better to merge this into staging? haskell-updates just means the change sits around even longer without doing anything as Darwin isn't even being built.


> I think the haskell deps that 9.8 is shipping cause that and this needs a fix.

This is kind of annoying. I was thinking that going to 9.4.8 and 9.8.4 bindists would have been a good option for the future.
