From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 12 Nov 2025 00:46:51 +0000
Message-ID: <456481.rc2516286959@nixpkgs.nixlore.dev>
In-Reply-To: <456481@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2516286959
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/run b/ci/github-script/run
> @@ -5,12 +5,16 @@ import { tmpdir } from 'node:os'
> [...]
>  async function run(action, owner, repo, pull_number, options = {}) {
>    const token = execSync('gh auth token', { encoding: 'utf-8' }).trim()
>  
> -  const github = getOctokit(token)
> +  // FIXME: Mirror this in the action-script workflows..
> +  // https://github.com/actions/github-script/issues/309
> +  const GitHubWithPlugins = GitHub.plugin(paginateGraphQL)
> +  const github = new GitHubWithPlugins(getOctokitOptions(token))

This FIXME is blocking, right? If we're going to paginate graphql, we need to have this plugin installed when running in production
