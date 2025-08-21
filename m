From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Thu, 21 Aug 2025 18:18:57 +0000
Message-ID: <435547.r3141777967@nixpkgs.nixlore.dev>
In-Reply-To: <435547@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#pullrequestreview-3141777967
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fundamental issue here may be the security limitations applied to the `pull_request` trigger when the PR is from a fork.

This would imply that to run the `test.yml` workflow, you _must_ push your PR branch to the non-fork nixpkgs repo rather than to your fork.

This would be especially inconvenient for non-committers.

Is it possible to configure these workflows so that they run as much as possible when the secrets are not available?

One complication is that you also cannot use `secrets` in `if` conditions, although you _can_ have a step check whether a secret is non-empty and write to `GITHUB_OUTPUT`. I guess you could do something similar with permissions, maybe using the permissions REST API endpoint?
