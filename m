From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: point documentation PRs at the styleguide
Date: Thu, 17 Sep 2026 08:23:39 +0000
Message-ID: <562912.rc4034663427@nixpkgs.nixlore.dev>
In-Reply-To: <562912.r5232956390@nixpkgs.nixlore.dev>
References: <562912@nixpkgs.nixlore.dev> <562912.r5232956390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562912#discussion_r4034663427
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reminders.js b/ci/github-script/reminders.js
> @@ -0,0 +1,156 @@
> [...]
> +/**
> + * Translates a glob pattern into a regular expression matching paths.
> + *
> + * `*` matches a path segment,
> + * `**` across segments.
> + *
> + * @param {string} pattern
> + */

Do we really need `globToRegExp`? If not, it feels like a maintenance burden.

1. We could write patterns as actual regexes, instead of globs. No translation needed. If the `reminders` list above is the only place we define path patterns, we could just define them as regex literals there.
1. If we _really_ need glob-patterns, we could consider using an existing globbing library; GitHub sometimes [uses fnmatch](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/creating-rulesets-for-a-repository#using-fnmatch-syntax) internally. Maybe not the best option if it means installing additional dependencies, though.

If we keep `globToRegExp`, it would benefit from some unit tests to nail down its behaviour.
