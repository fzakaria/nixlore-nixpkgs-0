From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Sun, 09 Nov 2025 07:24:34 +0000
Message-ID: <439074.c3507601453@nixpkgs.nixlore.dev>
In-Reply-To: <439074@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3507601453
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @adisbladis Before reverting what was brewing and collecting feedback for a long time, could you please provide more specific suggestions here?
> 
> > It has no internal usage & is pure overhead at the moment
> 
> It has external uses and was really expected even in 25.05. See #354012 for more context (also cc @nikstur here).
> 
> > The design looks overly memory intensive (way too many attrsets all over the place)
> 
> Could you please be more specific here? While the final implementation of this PR increases the total amount of attrsets needed for evaluation, [several](https://github.com/NixOS/nixpkgs/pull/430132) [spinoff](https://github.com/NixOS/nixpkgs/pull/430969) [PRs](https://github.com/NixOS/nixpkgs/pull/431756) reduced all these numbers significantly, which more than pays for this. Of course, it would be nice to keep optimising our eval times, but I think we should do this gradually, without reverting any new feature that needs more resources. You can't expect every PR to be perfectly optimised and not require any additional resources before it lands. This is just not how the world works.

You can't just say that something unrelated makes up for adding evaluation overhead. That's not how this works _at all_.
Using that logic I could go and introduce all sorts of performance regressions all over the place. Sounds great, eh?

> @adisbladis @K900 We need this feature to land in the release to start collecting data for vulnerability tracking initiatives. I find it very frustrating that you've decided that this needs to be reverted 2 months after it was merged with no proper review (apart from how "it looks") and with no time to address any feedback you might provide before the release.

I find your sense of urgency disturbing.. This is at the very core of nixpkgs and will seep in into the evaluation of every single derivation created.
Additionally this touches on API stability: The confidence of `meta` fields to be correct needs to be very high because we can't just go and break the API after the fact.
