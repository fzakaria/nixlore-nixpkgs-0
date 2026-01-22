From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: auto add '8.has: package (new)' and '8.has: package (update)' labels
Date: Thu, 22 Jan 2026 00:02:54 +0000
Message-ID: <482478.rc2714784074@nixpkgs.nixlore.dev>
In-Reply-To: <482478.patch.bf5645a0edff@nixpkgs.nixlore.dev>
References: <482478@nixpkgs.nixlore.dev> <482478.patch.bf5645a0edff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482478#discussion_r2714784074
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -304,9 +321,35 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +        ...context.repo,
> +        pull_number,
> +        per_page: 100,
> +      })
> +      const commitMessages = prCommits.map((c) => c.commit.message)
> +
> +      // Label new package PRs: "packagename: init at X.Y.Z"
> +      const newPackagePattern = /: init at\b/

This matches, e.g.,  [`nixos/timekpr: init at 0.5.8`](https://github.com/NixOS/nixpkgs/commit/33dfc47d5e3bd5f6aa5eb3180741fa4b31d50d8c).

Seems pretty rare though (a handful of times in 2025). And that example is misnamed, and actually does add a package. So maybe it's fine to keep as-is?
