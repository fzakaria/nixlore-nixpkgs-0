From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: point documentation PRs at the styleguide
Date: Tue, 22 Sep 2026 13:00:11 +0000
Message-ID: <562912.rc4071865487@nixpkgs.nixlore.dev>
In-Reply-To: <562912.patch.40bb73107df9@nixpkgs.nixlore.dev>
References: <562912@nixpkgs.nixlore.dev> <562912.patch.40bb73107df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562912#discussion_r4071865487
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -84,19 +84,19 @@ jobs:
> [...]
>                'ci/github-script/reviews.js',
>                'ci/github-script/supportedBranches.js',
>                'ci/github-script/supportedSystems.js',
>                'ci/github-script/withRateLimit.js',
>                'ci/pinned.json',
>                'pkgs/top-level/release-supported-systems.json',
> -            ].includes(file))) core.setOutput('pr', true)
> +            ].includes(file) || file.startsWith('ci/github-script/reminders/'))) core.setOutput('pr', true)

**Out of scope:** we could probably replace most of this list with a `file.startsWith('ci/github-script/')` or even a `file.startsWith('ci/')` if the cost of false-positives in the `ci` tree is not significant.
