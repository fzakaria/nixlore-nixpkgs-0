From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Fri, 22 Aug 2025 16:18:31 +0000
Message-ID: <435596.rc2294153638@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2294153638
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -24,6 +25,139 @@ module.exports = async ({ github, context, core }) => {
> [...]
> +      const nextCandidate = await mergeBase(branch)
> +      if (candidates[0].commits === nextCandidate.commits)
> +        candidates.push(nextCandidate)
> +      if (candidates[0].commits > nextCandidate.commits)
> +        candidates = [nextCandidate]
> +    }
> +
> +    const best = candidates.sort((a, b) => a.order - b.order).at(0)

I really like this `best` selection. Kudos.
