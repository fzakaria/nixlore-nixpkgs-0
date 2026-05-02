From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ci,workflows}: allow multiple blocking reviews
Date: Sat, 02 May 2026 20:31:41 +0000
Message-ID: <515922.rc3177182928@nixpkgs.nixlore.dev>
In-Reply-To: <515922.rc3177091083@nixpkgs.nixlore.dev>
References: <515922@nixpkgs.nixlore.dev> <515922.rc3177091083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515922#discussion_r3177182928
X-GitHub-Login: mdaniels5757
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

> Just to challenge this (and my understanding), aren't the workflow files themselves also untrusted in `pull_request` contexts, since the workflow yaml files come from the PR branch?
> My understanding was that `pull_request` events on PRs from forks do not have access to repo secrets, and that is why we can "use" them safely (because we aren't actually using them).

This is all correct. But we don't use `pull_request` outside of the `test` workflow: the rest is `pull_request_target`.

> If my understanding is correct, it's therefore misleading to suggest that the secrets themselves can be trusted in a `pull_request` (from a fork).

Not sure what you mean by "the secrets themselves can be trusted" here.

> Non-fork `pull_request` does have secrets access, though IIUC. That is trusted because the author needs contents:write to create a non-fork PR in the first place.

I didn't check this, but that sounds correct.

> The only time we really need to consider leaking secrets is `pull_request_target` jobs, which run from a trusted and privileged context but may checkout and/or evaluate untrusted code.

I wouldn't say _the only time_ (`issue_comment` can have injection problems), but between `pull_request` and `pull_request_target`, yes.
