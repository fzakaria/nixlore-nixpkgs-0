From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Sat, 25 Apr 2026 00:04:09 +0000
Message-ID: <513224.rc3140863962@nixpkgs.nixlore.dev>
In-Reply-To: <513224.rc3140812597@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev> <513224.rc3140812597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#discussion_r3140863962
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -7,9 +7,22 @@ function runChecklist({
> [...]
> +  // can queue the PR for once CI completes.
> +  const noPrFailures = !['error', 'failure'].includes(noPrFailuresState)
> +  const noPrFailuresMsg =
> +    noPrFailuresState === 'success'
> +      ? 'PR has no CI failures.'
> +      : noPrFailures
> +        ? `PR has no CI failures yet (\`no PR failures\` status: \`${noPrFailuresState ?? 'missing'}\`); auto-merge will queue the PR once CI completes.`
> +        : `PR has CI failures (\`no PR failures\` status: \`${noPrFailuresState}\`).`

Yeah unfortunately, i simplified check but still decided to give info about no PR failures status inside bot message
