From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Fri, 22 Aug 2025 16:07:47 +0000
Message-ID: <435596.rc2294131976@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.0601cf6fd086@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.0601cf6fd086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2294131976
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -65,16 +48,20 @@ jobs:
> [...]
>            script: |
> +            const targetsStable = JSON.parse(process.env.TARGETS_STABLE)
>              require('./trusted/ci/github-script/commits.js')({
>                github,
>                context,
>                core,
>                dry: context.eventName == 'pull_request',
> +              cherryPicks: context.eventName == 'pull_request' || targetsStable,

As a boolean, `cherryPicks` is missing a verb or something. `dry` makes some sense because it is both a verb itself and refers to the common "dry run" which doesn't do any actual work.

Suggest `commitsMustBeCherryPicked` or something like that. And maybe `dry` needs another coat of paint also. `performCodeReviewFeedback` (flipping the sense) or something similar.

I leave these musing without requesting any changes.
