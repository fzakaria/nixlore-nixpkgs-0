From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Tue, 25 Nov 2025 19:05:38 +0000
Message-ID: <464170.c3577151578@nixpkgs.nixlore.dev>
In-Reply-To: <464170@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#issuecomment-3577151578
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly, if we want consistency between who can use the merge bot and who triggers the label, I would be tempted to not allow committers to use the merge bot (because they don't need it, and if they only used the merge bot to merge PRs then I believe they would be subject to a retirement PR?).

In theory, I would like to encourage committers to use the merge-bot when they can, because they'd not use their commit bit - and we'd be able to see where current committers actually only need to be (trusted) maintainers to do their work in the future. Reducing commit bit where possible seems like a good idea.

However, that only works if they *don't use the merge-bot when it was only eligible because of their own committer status*. Aka a PR that is created by a committer, and thus becomes eligible, would still need that commit bit later on. Same for a PR that became eligible because of an approval of a committer.

All of that is very theoretical.. and I guess I would support stripping committers of the right to use the merge-bot. Let them use the button instead. This should solve your confusion while keeping the consistency I wish for.

> But that would probably make testing difficult for you all, and so we probably shouldn't?

I don't think I even own a merge-bot eligible package. Testing is entirely independent of that, so that's fine.
