From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/lint-commits: support PRs with over 250 commits, check for "fixup!" commits
Date: Wed, 11 Feb 2026 17:14:07 +0000
Message-ID: <486796.rc2794495424@nixpkgs.nixlore.dev>
In-Reply-To: <486796.patch.192119050233@nixpkgs.nixlore.dev>
References: <486796@nixpkgs.nixlore.dev> <486796.patch.192119050233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486796#discussion_r2794495424
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -42,15 +65,71 @@ async function checkCommitMessages({ github, context, core }) {
> [...]
> +      core,
> +    })
> +
> +    const shas = (
> +      await runGit({
> +        args: [
> +          'log',
> +          '--format=%H',

Any reason to use `log` over `rev-list`?
