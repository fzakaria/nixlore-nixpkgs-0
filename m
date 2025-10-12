From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 14:07:47 +0000
Message-ID: <451168.rc2424145620@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199994@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2424145620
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

Right, so that was not 100% correct. I fixed that in the meantime and now:
- If the merge itself fails, a comment *will* be posted, but without reference - so it will be tried again on the next run.
- If anything else fails, this will cause the scheduled job to fail, so I am notified via email. In *this* case there is no comment posted. The effect is the same - it will be tried again.

So no, nothing should be stuck entirely silently.
