From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/github-script/commits: various fixes and improvements
Date: Wed, 16 Jul 2025 15:13:09 +0000
Message-ID: <425789.rc2210721581@nixpkgs.nixlore.dev>
In-Reply-To: <425789.patch.c4496912fdea@nixpkgs.nixlore.dev>
References: <425789@nixpkgs.nixlore.dev> <425789.patch.c4496912fdea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425789#discussion_r2210721581
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -1,23 +1,26 @@
> [...]
> -        await github.rest.actions.listJobsForWorkflowRun({
> +        await github.paginate(github.rest.actions.listJobsForWorkflowRun, {
>            ...context.repo,
>            run_id: context.runId,
> +          per_page: 100,
>          })
> -      ).data.jobs[0].html_url +
> +      ).find(({ name }) => name == 'Check / cherry-pick').html_url +

So much better! Every `.data[0]` looks like a bug to me now. 🪲
