From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Mon, 24 Nov 2025 22:36:01 +0000
Message-ID: <464170.c3573005445@nixpkgs.nixlore.dev>
In-Reply-To: <464170@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#issuecomment-3573005445
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not convinced we actually want this. It'd be inconsistent because it'd allow using the merge-bot when the label is not set, which immediately brings up the question which _other_ cases there are for the merge-bot which are not reflected in the label?
> 
> The label's purpose is not to track activity or inactivity of maintainers - it's to signal when the merge-bot can be used and to advertise the bot's capabilities.

I'm not sure why I put the maintainers example first: my motivation for making this PR was the last one. I found it confusing for my PR to be labeled when the committer/maintainer approved it. It made me think that, as someone who did not maintain the packages in the PR, I could use the bot to merge my own committer-approved PR. (I believe there was discussion about adding this capability and it was rejected, but the label made me think that that decision was reconsidered.)

The label would still be present every time the merge bot could be useful, so I'm less concerned about failing to advertise its capabilities. (The people who could be helped by an advertisement are not committers, because the merge bot doesn't help committers do anything they can't do more easily themselves.)

Honestly, if we want consistency between who can use the merge bot and who triggers the label, I would be tempted to not allow committers to use the merge bot (because they don't need it, and if they only used the merge bot to merge PRs then I believe they would be subject to a retirement PR?). But that would probably make testing difficult for you all, and so we probably shouldn't?
