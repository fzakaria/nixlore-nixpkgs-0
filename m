From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Mon, 24 Nov 2025 22:22:26 +0000
Message-ID: <464170.rc2557893964@nixpkgs.nixlore.dev>
In-Reply-To: <464170.rc2554389946@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev> <464170.rc2554389946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#discussion_r2557893964
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -67,7 +67,11 @@ function runChecklist({
> [...]
>    } else {
>      // This is only used when no user is passed, i.e. for labeling.
> -    checklist['PR has maintainers eligible to merge.'] = eligible.size > 0
> +    // We don't need to have a label if every eligible maintainer is also a
> +    // a committer (because every maintainer can merge it themselves anyways).
> +    checklist['PR has non-committer maintainers eligible to merge.'] =
> +      eligible.size > 0 &&
> +      eligible.size !== eligible.intersection(committers).size

> another alternative would be `eligible.difference(committers).size > 0` - I feel like this would be easier to match with the textual description of the check.

Ooh, I like that. Done. It makes the first condition redundant, too, but I left both in for clarity. I can remove if you prefer, of course.
