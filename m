From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Mon, 24 Nov 2025 02:20:58 +0000
Message-ID: <464170.rc2554510913@nixpkgs.nixlore.dev>
In-Reply-To: <464170.rc2554389946@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev> <464170.rc2554389946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#discussion_r2554510913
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

Perhaps it's simpler, but it is not equivalent. :)

If we have 2 maintainers, one of which is a committer and one of which is not, then:
* `eligible` will contain both maintainers (and so `eligible.size === 2`)
* `committers` will contain one maintainer
* `eligible.intersection(committers).size` will contain the committer maintainer, and therefore will be 1.
* With your code, `eligible.intersection(committers).size === 0` will be false, resulting in the checkbox being set to `false` (despite the eligible non-committer maintainer).
* With my code, `eligible.size !== eligible.intersection(committers).size` will be `2 !== 1`, which is true, resulting in the checkbox being set to `true`.
