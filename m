From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Mon, 26 Jan 2026 10:18:10 +0000
Message-ID: <483150.c3798838337@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3798838337
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to disagree here. Fixing `magic-vlsi` and fixing `or-tools` are two independent goals that do not interact with each other. It’s only incidental that they are both needed for `librelane`. As for `nix-review`, that’s just a tool used by reviewers; satisfying `nix-review` is not the goal, and it is fine for PRs to leave `nix-review` failures if they aren’t regressions due to the PR itself.

I expect both the `magic-vlsi` and the `or-tools` fixes will need further rounds of review, and it makes sense to keep them separate.

As the maintainer for `or-tools`, my largest concerns on this side are:

- Disabling the tests is not a solution, and will prevent us from catching many kinds of legitimate problems in the future.
- I don’t see any information about what the actual problem with Python 3.14 is at the provided link.
- There’s a heavy volume of irrelevant changes mixed in with the alleged fixes.
