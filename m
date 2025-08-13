From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] xen: 4.19.3-unstable-2025-07-09 -> 4.19.3
Date: Wed, 13 Aug 2025 06:29:38 +0000
Message-ID: <431344.c3182354475@nixpkgs.nixlore.dev>
In-Reply-To: <431344@nixpkgs.nixlore.dev>
References: <431344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431344#issuecomment-3182354475
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a `4.workflow: change-exclusive-to-stable` label is more visible and would also skip the bot from checking the PR?

The thing I don't like about a label is that there is a timing component involved. Most likely, I'd create a PR.. and then a little while after it's open, I realize "Ah, I need to add that label". Then I do... but the job has already started its work, so the review is going to come in no matter what.

Of course, the job could check for current labels right before posting the review.. hm.

We should also consider, that it's possible to mix backport commits with genuine non-backport commits. In that case, the job should still run, for sure.

On the other side, a label for reviewers is certainly more visible than something in the commit message. We could use a label just to *communicate* this to reviewers.

So:
- Have something in the commit message (doesn't need to be the subject line, can also be a footer or so) to indicate a non-backport-on-purpose commit.
- Have CI set a label in this case, so that reviewers know they have to take a closer look.

This label could just be... **not** setting `4.workflow: backport`, but something else instead (?).
