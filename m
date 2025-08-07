From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Thu, 07 Aug 2025 09:50:05 +0000
Message-ID: <431146.c3163358716@nixpkgs.nixlore.dev>
In-Reply-To: <431146@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#issuecomment-3163358716
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does introducing this require a corresponding change to the [nixpkgs-merge-bot](https://github.com/NixOS/nixpkgs-merge-bot)?

That's a very important point, thanks for raising it. I looked into it:
- `nixpkgs-merge-bot` uses the GH REST API to merge: https://github.com/NixOS/nixpkgs-merge-bot/blob/84230ab0e27e1e69b1e395a784cdf5f2cd1066da/nixpkgs_merge_bot/github/github_client.py#L233-L251
- The `gh pr merge` CLI command is described to [either merge or add to the queue, possibly also enabling auto-merge](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/merging-a-pull-request-with-a-merge-queue?tool=cli#adding-a-pull-request-to-a-merge-queue).
- The CLI tool either merges or enables auto-merge via GraphQL API, not REST API: https://github.com/cli/cli/blob/cf1e14c33974711c81f7a1f71c92a0fd339adf43/pkg/cmd/pr/merge/http.go#L88-L96
- "auto-merge" is said to also add to the merge queue: https://github.com/cli/cli/blob/cf1e14c33974711c81f7a1f71c92a0fd339adf43/pkg/cmd/pr/merge/merge.go#L303-L304

My conclusion: The nixpkgs-merge-bot would very likely try to bypass the merge queue every time. Since the bot doesn't seem to be part of the nixpkgs-committers team, it would fail to do so. The merge-bot would be broken.

I think the merge-bot needs to replicate the logic of the CLI tool: Check whether the PR needs a merge queue and if yes enable auto-merge via graphql instead of merging directly.
