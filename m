From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 10:04:56 +0000
Message-ID: <451168.rc2423465544@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423200754@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423200754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423465544
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/submitted-review.yml b/.github/workflows/submitted-review.yml
> @@ -0,0 +1,80 @@
> [...]
> +defaults:
> +  run:
> +    shell: bash
> +
> +jobs:
> +  # The `bot` workflow reacts to comments with @NixOS/nixpkgs-merge-bot references, but might only
> +  # pick up a comment after 10 minutes or so. To give the user instant feedback, this job adds
> +  # a reaction to these comments.

Would it be possible to have comment.yml triggered on _both_ `issue_comment` and `workflow_run`? That way we avoid the duplication.

I guess this is just a conceptual shift from "one workflow per trigger" to "one workflow per task".

If the script needs to behave differently for each event, or based on what metadata is in context, then that could be done with JS conditionals.
