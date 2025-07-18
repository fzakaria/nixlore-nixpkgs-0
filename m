From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: shorten inline comments
Date: Fri, 18 Jul 2025 10:26:26 +0000
Message-ID: <426309.c3088959560@nixpkgs.nixlore.dev>
In-Reply-To: <426309@nixpkgs.nixlore.dev>
References: <426309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426309#issuecomment-3088959560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TL;DR: Encourage reading docs, but don't discourage creating (imperfect) PRs.

I do agree with that, absolutely. The bigger underlying theme I'd like to go for is to increase the ability for authors to help themselves, without relying on feedback from reviewers - especially in the early phases of a PR. Speeding up that process helps everyone involved - including the learning process for new contributors.

Some of the TODOs in these lists require judgement by more experienced people. But some of these points don't. And I think we should put the latter more in focus.

> The notes about the changelog or the upstream homepage are important.. but are too late to add here. They should already be in the commit

We can also solve that via CI and automation. We want some basic commit message validation anyway. I plan to extend `ci/github-script/commits.js` with that, because it works on the commit structure of a PR anyway. It also has the "require changes" review thing. I can imagine something like a dismissable warning for a package update commit without a commit message body - this warning can then tell them to add changelog/release note references. (Before we can do that, we need to make sure that all auto-updates add *something* to the commit message body, too, to avoid flagging all of these)
