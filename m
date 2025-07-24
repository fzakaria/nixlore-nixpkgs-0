From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: remove +1 footer
Date: Thu, 24 Jul 2025 15:42:21 +0000
Message-ID: <426306.c3113964028@nixpkgs.nixlore.dev>
In-Reply-To: <426306@nixpkgs.nixlore.dev>
References: <426306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426306#issuecomment-3113964028
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don’t want the CI action – not enough to actually hit the “request changes” button but enough to wish I felt like it would be reasonable to – but find it hard to articulate exactly why. I don’t worry about the CPU time, since it’s trivial. There could be an effect on job concurrency, I suppose? But my main hesitation is about the act of automatically editing every PR message itself.

I think the main objection I have is *unknown unknowns*; a footer has no way of going wrong, and I think the costs it has are *super trivial*, whereas adding it in CI feels Rube Goldberg‐y in a way I really don’t like. It’s not so much about any one potential issue that could occur but the fact that we’re even opening things up to the additional complexity and potential issues for something so trivial.

Random attempts to generate concrete objections:

1. I don’t see why the footer is so important it must be on every PR. You can erase the entire checklist and have a PR that makes no claim to following the contribution guidelines but we insist on adding a footer about emoji reactions? Why? Maybe the PR is one that it would be unsuitable to have people vote on and the contributor deliberately wants to edit it out? Maybe they want to invite thumbs down feedback too, and want to adjust it as appropriate?

2. But even if getting it on every PR is the goal, what if the CI job fails? We‘ve had lots of random transient GitHub Actions failures. Surely the failure case there is more salient than it being removed from the template by deliberate action? It’s just unnecessary moving parts to me.

3. The “edited” indicator on a PR currently indicates that it has undergone some kind of revision in intent. A reader may want to check the history of the PR to contextualize past discussion. That immediately‐visible signal would be lost.

4. Race conditions – email notifications will be sent out before the footer is added (I guess this is okay?), but you might also immediately notice a typo and go to edit it and the CI job runs in the meantime and you clobber the footer… (Edit: I immediately noticed two issues in this comment and edited it right after posting, including in this very list item!)

It just seems incredibly pointless to me, and I judge its benefit to be so little or even negative that I find it hard to imagine the potential issues not making it net harmful in my estimation. I would think that even if I thought the footer itself was a net positive.
