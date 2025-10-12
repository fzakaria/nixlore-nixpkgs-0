From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 09:25:40 +0000
Message-ID: <451168.rc2423443467@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199994@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423443467
X-GitHub-Login: wolfgangwalther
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

I still prefer the scheduled approach, due to error recovery: https://github.com/NixOS/nixpkgs-merge-bot/issues/211#issuecomment-3232487872

The current implementation is done so that if the merge fails, no comment will be posted - and on the next scheduled run the merge is tried again. Since we still have merges not happening from time to time, which then need to be re-done manually, I think the scheduled run is actually an *improvement* for UX overall.

Given that we have merge queues, merges are never instant anyway. Also - it is really not important *when* exactly a PR is merged.
