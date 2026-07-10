From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steelix: build grammars from source
Date: Fri, 10 Jul 2026 12:32:12 +0000
Message-ID: <540253.c4935276089@nixpkgs.nixlore.dev>
In-Reply-To: <540253@nixpkgs.nixlore.dev>
References: <540253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540253#issuecomment-4935276089
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I'm not sure how to approach this, since the number of new grammars is too big. Any guidance on how I can approach this would be appreciated.

I know my opinion will be divisive in this community but I would use an LLM asking to add every grammar from your list using the same urls as the ones from `steelix`'s upstream `languages.toml` (but with the latest version obviously) double checking that there are no duplicate grammars with different names and then both steelix locked versions and the default ones in nixpkgs build. I would also ask to double check that the licenses are correct. Then I would manually check the built derivations by opening at source file in at least one of the new languages to see if it's highlighted.

Probably the agent will produce a script to do this which is what I would have done before LLMs, even if honestly with ~40 grammars perhaps I would have done this manually (yes it would have been a pain).

Also since these packages will be needed only by steelix I think that doing everything in this PR is not bad, it may speedup the review/merge process.
