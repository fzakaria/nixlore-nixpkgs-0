From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 15:06:11 +0000
Message-ID: <507676.c4207267534@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4207267534
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The benefit of new use cases enabled by it outweigh the cost of having extra constraints on the code, that is not the problem, but it does mean that the net improvement is marginal.

Sorry, I don't follow and feel like i am missing the hypothesis leading to this conclusion: What does mean that the net improvement is marginal here?

The net improvement from my POV would be that you can actually build (& test & hack on!) much more minimal module sets in practice, which to the best of my knowledge you can't do today.

> ignoring tech debt means leaving those warts in place and having to track and resolve them later in a more complicated scenario because of the added constraints.

"ignoring tech debt" here would mean to continue allowing evaluation only with all the modules loaded, no? In my understanding, I am tackling tech debt, just with a rather pragmatic approach.

Could you explain what would make the later scenario here more complicated? Looser coupling of the modules should rather make it *easier* to modify the layering, no?
To me it seems like an undefined option is semantically as good as an _unset_ one with a default, no? And one could still distinguish between the two were needed with the suggested patterns.

So idea the idea would be: we unlock minimal evaluation now, gain flexibility and tests that actually evaluate smaller sets to give us immediate feedback for upcoming changes.

The main alternative I could see would be to get the layering just right against a moving master branch, before even gaining the capabilities to evaluate and track on an ongoing basis. That means it's "all or nothing".  A data point in this direction for me would older initiatives in this direction that afaik all stalled after a while of trying to "boil the ocean". 
Is there another, equally iterative approach, that I am missing?
