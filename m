From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Fri, 22 Aug 2025 16:16:32 +0000
Message-ID: <435596.rc2294150059@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2294150059
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -24,6 +25,139 @@ module.exports = async ({ github, context, core }) => {
> [...]
> +    let candidates = [await mergeBase(classify('master'))]
> +    for (const release of releases) {
> +      const nextCandidate = await mergeBase(release)
> +      if (candidates[0].commits === nextCandidate.commits)
> +        candidates.push(nextCandidate)
> +      if (candidates[0].commits > nextCandidate.commits)
> +        candidates = [nextCandidate]
> +      // The number 10000 is principially arbitrary, but the GitHub API returns this value

```suggestion
      // The number 10000 is principally arbitrary, but the GitHub API returns this value
```
