From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/pr: block merging PRs when jobs have been cancelled
Date: Tue, 12 Aug 2025 12:59:47 +0000
Message-ID: <433060.c3179235549@nixpkgs.nixlore.dev>
In-Reply-To: <433060@nixpkgs.nixlore.dev>
References: <433060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433060#issuecomment-3179235549
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suspect we'll discover this isn't what we need, but it's worth the experiment.
> 
> What makes you believe this?

Reading the docs carefully:

> [cancelled](https://docs.github.com/en/actions/reference/workflows-and-actions/expressions#cancelled)
>
> Returns true if the workflow was canceled.

and

> [failure](https://docs.github.com/en/actions/reference/workflows-and-actions/expressions#failure)
>
> Returns true when any previous step of a job fails. If you have a chain of dependent jobs, failure() returns true if any ancestor job fails.

OK, that's clearly a difference. I had assumed `cancelled()` to work the same way as `failure()`... but it does not.
