From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 11 Oct 2025 23:03:08 +0000
Message-ID: <451168.rc2423200754@nixpkgs.nixlore.dev>
In-Reply-To: <451168.r3327672261@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.r3327672261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423200754
X-GitHub-Login: emilazy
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

We need this twice because you can do it in an approval review too?

Could we share the common logic between the two? It’d be nice to have the message detection and eye‐reacting in a shared file.
