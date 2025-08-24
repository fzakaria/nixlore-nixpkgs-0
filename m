From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Sun, 24 Aug 2025 10:10:33 +0000
Message-ID: <435547.rc2296599570@nixpkgs.nixlore.dev>
In-Reply-To: <435547.rc2296355425@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.rc2296355425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2296599570
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -16,7 +16,7 @@ module.exports = async ({ github, context, core, dry }) => {
>            run_id: context.runId,
>            per_page: 100,
>          })
> -      ).find(({ name }) => name === 'Check / cherry-pick').html_url +
> +      ).find(({ name }) => name.includes('cherry-pick')).html_url +

Yeah, you're right - that's not very robust. Especially when #435596 changes it to just `includes('commits')`, which is even less unspecific.

I looked at the API results for this PR, the job names are actually:
- Test: `PR / Check / cherry-pick`
- PR: `Check / cherry-pick`

Aka what we see in the UI is always the workflow name + `/` + the job name. All the remaining `/` are in the job name.

Thus, I went with `.endsWith('Check / cherry-pick')`.
