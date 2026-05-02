From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ci,workflows}: allow multiple blocking reviews
Date: Sat, 02 May 2026 20:49:36 +0000
Message-ID: <515922.rc3177205424@nixpkgs.nixlore.dev>
In-Reply-To: <515922.rc3177091083@nixpkgs.nixlore.dev>
References: <515922@nixpkgs.nixlore.dev> <515922.rc3177091083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515922#discussion_r3177205424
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

SGTM. I think my objection was based on me (wrongly) conflating "pull requests" with "`pull_request` context".

> > If my understanding is correct, it's therefore misleading to suggest that the secrets themselves can be trusted in a `pull_request` (from a fork).
> 
> Not sure what you mean by "the secrets themselves can be trusted" here.

I was trying to say that `pull_request` runs don't have access to secrets, so the question of trust is irrelevant there. But _my_ statement is irrelevant if we're not specifically talking about `pull_request` context anyway.
