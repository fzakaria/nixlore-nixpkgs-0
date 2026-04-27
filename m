From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Mon, 27 Apr 2026 17:05:13 +0000
Message-ID: <509450.r4182758288@nixpkgs.nixlore.dev>
In-Reply-To: <509450@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#pullrequestreview-4182758288
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi Nixpkgs core team!
> 
> Here's a concrete PR for you to pick apart. I hope that we can arrive at an agreement to try out either this or an alternative PR that makes some kind of move against the status quo.

Apologies for the delay in responding here; I’ve been preoccupied lately. I’m just speaking in a personal capacity here, as we haven’t had the chance to look at it as a team (though I’m not sure if that’s necessary either).

I responded about how the specific migration here could be handled without `stateVersion` in https://discourse.nixos.org/t/incrementally-salvaging-stateversion/76848/56. It’s my personal opinion that the example case here isn’t an ideal one for showcasing the value of this, as a result; but then, I would say that, since I think `stateVersion` in general is basically never required :)

> All reviewers: I would like to see this merged or reimplemented by the end of the month (11 days from now), so that it makes it into the release. Please speak up, even if it's just a ‘hold’ with no details, if you would be unhappy with a self-merge on that timeline.

I don’t want to do any hard blocking here, but I do feel hesitant about about changing the recommendation for how modules should be written after the freeze deadline (although I realize it’s only a few days either way) and before getting more data on how many uses of this are actually required. (Sorry, I know this is an unhelpfully vague emotion to express, but it’s an honest one!)

> We're talking about a few dozen modules here; I expect I can solo most if not all of them within the next release cycle.

I do hope that that can involve getting rid of `stateVersion` uses! I really do think that the cases that can’t be pretty easily handled without it are few and far between – and that there are valid use cases to not set it all, which eliminating uses helps with immediately.

I’m happy to be put on the spot to justify how I think the next tricky case ought be handled without it, availability permitting :)
