From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 10:19:52 +0000
Message-ID: <451168.rc2423472318@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199994@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423472318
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

I don't think this solves the actual problems:
- Scanning for existing labels is also scheduled - so not instant.
- Relying on the label is unsafe - anyone could set it. So we need to do all the checks anyway.
- We would still need to look at the timeline to see *when* the label was added and which head SHA this refers to.
- We would probably need logic to remove the label once the branch was pushed to again.
