From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 16:45:10 +0000
Message-ID: <435596.rc2291613262@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2291613262
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -51,6 +51,107 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +        candidates.push(nextCandidate)
> +      if (candidates[0].commits > nextCandidate.commits)
> +        candidates = [nextCandidate]
> +      // The number 10000 is principially arbitrary, but the GitHub API returns this value
> +      // when the number of commits exceeds it in reality. The difference between two stable releases
> +      // is certainly more than 10k commits, thus this works for us as well: If we're targeting
> +      // a wrong release, the number *will* be 10000.
> +      if (candidates[0].commits < 10000) break

I don't like relying on these kinda implementation details. But I think this is fine.

If GitHub ever increase the max commits number, this code should continue to work the same in most cases, unless the user somehow manages to base on a commit that is 10k+ old but still part of this release.

If GitHub ever reduces the max commits number, then this code will stop working. I think we'd spot this quickly though, because no PR would be considered to be targeting _any_ release version.
