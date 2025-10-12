From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 09:59:34 +0000
Message-ID: <451168.rc2423461425@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199994@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423461425
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/comment.yml b/.github/workflows/comment.yml
> @@ -0,0 +1,49 @@
> [...]
> +defaults:
> +  run:
> +    shell: bash
> +
> +jobs:
> +  # The `bot` workflow reacts to comments with @NixOS/nixpkgs-merge-bot references, but might only
> +  # pick up a comment after 10 minutes or so. To give the user instant feedback, this job adds
> +  # a reaction to these comments.

Another way we could approach this would be for the "on comment" workflow to add an "auto-merge" label to the PR, and the main merge-bot workflow to look for PRs with that label instead of explicitly looking for the comment.

This has the advantage that:
- If something goes wrong, you can remove the label; instead of needing to delete/edit the original comment
- If you are "in the know" and want to reduce notification spam, you can apply the label manually without any comment
- (I assume) it is simpler to search for PRs with a label than scan every PR for a specific comment in the scheduled run
  - If not simpler, then at least more efficient?
