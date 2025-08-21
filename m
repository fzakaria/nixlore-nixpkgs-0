From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Thu, 21 Aug 2025 19:36:01 +0000
Message-ID: <435547.c3211842655@nixpkgs.nixlore.dev>
In-Reply-To: <435547@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#issuecomment-3211842655
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A fundamental issue here may be the security limitations applied to the `pull_request` trigger when the PR is from a fork.
> 
> This would imply that to run the `test.yml` workflow, you _must_ push your PR branch to the non-fork nixpkgs repo rather than to your fork.
> 
> This would be especially inconvenient for non-committers.
> 
> Is it possible to configure these workflows so that they run as much as possible when the secrets are not available?

Note that this is already the case - this PR doesn't change anything in that regard. We already have the case that:
- PRs in `pull_request` events try to do as much as they can.
- PRs in `pull_request` have different privileges between "not from fork" and "from fork" scenarios.

There's not much we can do different here without *tripping* up `actionlint`. That's why the secrets and permissions are all passed down from the `test.yml` workflow, even if they are most often dysfunctional.

To clarify: The `test.yml` workflow should already work both from forks and from within the same repo.
