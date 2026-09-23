From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: enforce Automation/AI policy for commit attribution
Date: Wed, 23 Sep 2026 23:49:47 +0000
Message-ID: <566358.rc4088413544@nixpkgs.nixlore.dev>
In-Reply-To: <566358.patch.00f01700804e@nixpkgs.nixlore.dev>
References: <566358@nixpkgs.nixlore.dev> <566358.patch.00f01700804e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566358#discussion_r4088413544
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -220,3 +221,80 @@ async function checkCommitMetadata({ commits, core }) {
> [...]
> +  /** @param {string} trailer */
> +  const emailFromTrailer = (trailer) =>
> +    trailer.match(/<([^>]+)>/)?.[1]?.toLowerCase()
> +  const offenders = commits
> +    .filter(
> +      (commit) =>
> +        !commit.trailers.some((trailer) => /^Assisted-by:/i.test(trailer)),
> +    )

See https://github.com/NixOS/nixpkgs/pull/562437#issuecomment-5646673284
