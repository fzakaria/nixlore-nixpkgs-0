From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix cygwin build
Date: Wed, 03 Dec 2025 21:56:01 +0000
Message-ID: <467538.c3609008867@nixpkgs.nixlore.dev>
In-Reply-To: <467538@nixpkgs.nixlore.dev>
References: <467538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467538#issuecomment-3609008867
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais how would you like the changes to be merged (preemptively create many PRs? Split out dynamically based on what needs more review?)

In my experience doing musl, the fastest way to get something like this through review and merged is:

- Open one PR per fixed package.  For packages that require a dependency to be fixed first, wait until the dependency PRs are fixed before opening the PR for the dependent.  This lets simple changes get finalised fast, which will make subsequent review cycles faster, because it limits what has to be rechecked repeatedly to only the controversial stuff.  Smaller PRs = more distributed review, less overwhelmed reviewers, faster review cycles.
- Use a draft PR or tracking issue to let interested people find all such PRs.  (I don't usually bother with this but it probably does help if you have the energy to keep it updated.)
- Request review from people generally interested in the initiative as well as the topic.
- Just send mass rebuilds to staging. The staging process has relatively fixed waiting period once changes are in it, whereas review doesn't, so getting a simple, mass-rebuild diff into staging will often end up with it in master faster than getting a PR with a more complicated rebuild-avoiding diff merged straight to master.
