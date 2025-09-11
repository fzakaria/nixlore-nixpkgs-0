From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{merge_group,pr}: fail status check explicitly
Date: Thu, 11 Sep 2025 18:09:14 +0000
Message-ID: <442118.rc2341959702@nixpkgs.nixlore.dev>
In-Reply-To: <442118.rc2341950501@nixpkgs.nixlore.dev>
References: <442118@nixpkgs.nixlore.dev> <442118.rc2341950501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442118#discussion_r2341959702
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -50,6 +52,6 @@ jobs:
>                // Do NOT change the name of this, otherwise the rule will not catch it anymore.
>                // This would prevent all PRs from merging.
>                context: 'no PR failures',
> -              state: 'success',
> +              state: JSON.parse(process.env.RESULTS).every(result => result == 'success') ? 'success' : 'error',

I'd rather do that when we get there. I like the failure mode of *not* doing it right now better: When we add such an `if` condition, merges will be prevented. We can *then* figure out what's the thing that we want to do in this case. If we silently proceed - we might not notice and accidentally merge stuff that we didn't intend to.
