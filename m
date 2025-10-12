From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 10:26:31 +0000
Message-ID: <451168.rc2423474940@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423200754@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423200754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423474940
X-GitHub-Login: wolfgangwalther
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

> That way we avoid the duplication.

Not really, because the message detection is also duplicated in `merge.js` itself. We have 3 places where the same code is used right now.

I'm planning to put these into reusable functions in `merge.js` and then import that.



> Would it be possible to have comment.yml triggered on _both_ `issue_comment` and `workflow_run`?

This approach is a bit annoying, because the two events really behave very differently. I am thinking about merging the `dismissed-review` and `submitted-review` workflows, though - they *also* share a lot of logic, the part where they need to find the right PR, list the reviews etc.

I think doing both gives us the least duplication overall.
