From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Fri, 06 Mar 2026 02:49:59 +0000
Message-ID: <495531.rc2893515211@nixpkgs.nixlore.dev>
In-Reply-To: <495531.patch.58f002f95010@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.patch.58f002f95010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2893515211
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -67,68 +46,33 @@ async function checkCommitMessages({ github, context, core, repoPath }) {
> [...]
> +  const conventionalCommitTypes = [
> +    'build',
> +    'chore',
> +    'docs',
> +    'feat',
> +    'feature',
> +    'fix',
> +    'perf',

This will trip up on commits related to the `perf` package:

https://search.nixos.org/packages?channel=unstable&show=perf

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pe/perf/package.nix
