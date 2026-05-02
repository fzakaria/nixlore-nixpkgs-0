From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ci,workflows}: allow multiple blocking reviews
Date: Sat, 02 May 2026 19:07:30 +0000
Message-ID: <515922.rc3177091083@nixpkgs.nixlore.dev>
In-Reply-To: <515922.patch.636fc1336691@nixpkgs.nixlore.dev>
References: <515922@nixpkgs.nixlore.dev> <515922.patch.636fc1336691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515922#discussion_r3177091083
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -16,6 +16,14 @@ on:
>          required: true
>          type: string
>      secrets:
> +      # Can be provided in pull requests because the job it is used in does
> +      # not evaluate untrusted code.
> +      NIXPKGS_COMMIT_CHECK_APP_PRIVATE_KEY:

Just to challenge this phrasing (and my understanding), aren't the workflow files themselves also untrusted in `pull_request` contexts, since the workflow yaml files come from the PR branch?

My understanding was that `pull_request` events on PRs from forks do not have _access_ to repo secrets, and _that_ is why we can "use" them safely (because we aren't _actually_ using them).

If my understanding is correct, it's therefore misleading to suggest that the secrets themselves can be trusted in a `pull_request` (from a fork).

Non-fork `pull_request` _does_ have secrets access, though IIUC. That is trusted because the author needs `contents:write` to create a non-fork PR in the first place.

The only time we really need to consider leaking secrets is `pull_request_target` jobs, which run from a trusted and privileged context but may checkout and/or evaluate untrusted code.
