From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: auto add '8.has: package (new)' and '8.has: package (update)' labels
Date: Fri, 23 Jan 2026 23:11:00 +0000
Message-ID: <482478.rc2723147061@nixpkgs.nixlore.dev>
In-Reply-To: <482478.rc2714784074@nixpkgs.nixlore.dev>
References: <482478@nixpkgs.nixlore.dev> <482478.rc2714784074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482478#discussion_r2723147061
X-GitHub-Login: qweered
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

done
