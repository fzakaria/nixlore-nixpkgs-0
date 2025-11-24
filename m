From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Mon, 24 Nov 2025 09:47:44 +0000
Message-ID: <464170.rc2555478725@nixpkgs.nixlore.dev>
In-Reply-To: <464170.rc2554389946@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev> <464170.rc2554389946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#discussion_r2555478725
X-GitHub-Login: wolfgangwalther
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

another alternative would be `eligible.difference(committers).size > 0` - I feel like this would be easier to match with the textual description of the check.
