From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Wed, 02 Sep 2026 12:35:17 +0000
Message-ID: <552047.c5509607813@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#issuecomment-5509607813
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feel free! Meanwhile, I noticed that `ugarit` is still using C4 and is exported as a first-class package rather than via `chickenPackages_4`. It looks pretty much unmaintained itself, though. I'll try to ping its author to see whether he has any plans to port it to C6.

He already got back to me and says he intends to port it to C6 some time soon as he is still actively using it himself. How about we mark C4 for removal and then actually follow through with it once ugarit is ported?

> > Only `feathers` is still broken, whose tarball contains no sources.
> 
> I've pinged Felix about this. Could be a technical issue with the egg index.

FTR: The tarball *does* contain sources which can easily be verified by unpacking it :wink: That was probably an assumption hallucinated by the clanker due to the misleading error of `feathers.scm` missing. It's actually a bug in its egg specification (feathers is really implemented in Tcl) which leads to this error due to `eggDerivation`'s build and install phase separation (it works fine if you use `chicken-install` to fetch, build and install it on one go which is why it hasn't been noticed so far). That being said, Felix informed me that he is going to deprecate feathers anyway, so we might as well leave it marked broken.
