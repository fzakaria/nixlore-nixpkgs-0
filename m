From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop gm6k
Date: Wed, 27 Aug 2025 06:27:30 +0000
Message-ID: <437082.c3226920887@nixpkgs.nixlore.dev>
In-Reply-To: <437082@nixpkgs.nixlore.dev>
References: <437082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3226920887
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [minetest-mapserver] Did you expect me to ACK them all?

Yes.

> Still, I'll have a look now since you seem to need a newer version.

I don't. The fact that this is broken for months without anybody noticing probably means this package is *unused*. So a viable option might also be to drop the package. Especially since you're saying it's actually only useful as a dependency? In that case, if there's no in-tree user, there's no justification to keep it, I think.

> Considering that there is no actual practical impact visible from my presumed "non-maintenance",

There is practical impact:
- PRs without a pinged maintainer get a `needs: reviewer` label and need manual interaction to find somebody to review.
- PRs without feedback from maintainers need to be reviewed by others, who are not as familiar with the package. That's additional work, compared to the maintainers.
- PRs without feedback from maintainers need to be explicitly waited for until the "waiting for maintainer feedback period" expires. See https://github.com/NixOS/nixpkgs/tree/master/maintainers#definition-and-role-of-the-maintainer. Not everyone does that, but I certainly do - and its additional work for me and an additional delay for package updates. Keeping many otherwise ready PRs open for longer than needed also hurts overall visibility of these PRs that still need to be worked on.

> one might think that it implies external reasons (#437085) for requesting a drop. I guess this is not the implication you intended.

No, that's not the case. I regularly open these kinds of PRs, see https://github.com/NixOS/nixpkgs/issues?q=state%3Aclosed%20is%3Apr%20author%3Awolfgangwalther%20maintainers%20drop%20in%3Atitle. I do so whenever I encounter an inactive maintainer. In this case, I came here via running the script in #437078.

> Obviously I'm not the maintainer, but...where's the reported issue for it? Or generally how would a maintainer know?

I think the general assumption today is that a maintainer has a higher likelihood of *using* their own packages and thus would eventually notice the package breaking.

> I've not yet found a working mechanism to get automatically pinged about broken packages (subscribing to hydra notifications did nothing last time I checked).

Yeah, that's true. That's certainly something that we all need, I don't know a good way either.
