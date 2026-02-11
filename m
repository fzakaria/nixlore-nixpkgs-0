From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/lint-commits: support PRs with over 250 commits, check for "fixup!" commits
Date: Wed, 11 Feb 2026 17:18:52 +0000
Message-ID: <486796.rc2794516219@nixpkgs.nixlore.dev>
In-Reply-To: <486796.patch.192119050233@nixpkgs.nixlore.dev>
References: <486796@nixpkgs.nixlore.dev> <486796.patch.192119050233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486796#discussion_r2794516219
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -42,15 +65,71 @@ async function checkCommitMessages({ github, context, core }) {
> [...]
> +      .filter(Boolean)
> +
> +    commits = await Promise.all(
> +      shas.map(async (sha) => ({
> +        sha,
> +        message: (
> +          await runGit({
> +            args: ['log', '--format=%s', '-1', sha],

Here, `git log -1` or `git show --no-patch` does make sense, as we need the subject (`%s`)
