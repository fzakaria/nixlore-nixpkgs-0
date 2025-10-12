From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 08:29:38 +0000
Message-ID: <451168.rc2423405027@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423200104@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423200104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423405027
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/comment.yml b/.github/workflows/comment.yml
> @@ -0,0 +1,49 @@
> [...]
> +                  addReaction(input: {
> +                    content: EYES,
> +                    subjectId: $node_id
> +                  })
> +                  { clientMutationId }
> +                }`,
> +                { node_id },
> +              )

I would hope that any user spamming `@NixOS/nixpkgs-merge-bot` comments would hit their own rate limits way before we hit ours here, so I'd consider the risk low.

But thinking about this made me realize that the :eyes: reactions and the merge are run with different tokens - that also means they appear with different users, so this might be confusing... will have to look into this again.
