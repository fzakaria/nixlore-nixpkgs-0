From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Fri, 22 Aug 2025 16:10:50 +0000
Message-ID: <435596.rc2294139466@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.c96b0e6d3df6@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.c96b0e6d3df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2294139466
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -16,7 +17,7 @@ module.exports = async ({ github, context, core, dry }) => {
>            run_id: context.runId,
>            per_page: 100,
>          })
> -      ).find(({ name }) => name === 'Check / cherry-pick').html_url +
> +      ).find(({ name }) => name.includes('commits')).html_url +

The name matters! If the provenance suggestion is taken, this would need to change as well.
