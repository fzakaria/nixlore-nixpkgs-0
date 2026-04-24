From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Fri, 24 Apr 2026 23:46:16 +0000
Message-ID: <513224.rc3140812597@nixpkgs.nixlore.dev>
In-Reply-To: <513224.patch.0c1c3d481397@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev> <513224.patch.0c1c3d481397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#discussion_r3140812597
X-GitHub-Login: mdaniels5757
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

This does not really work with the checklist concept: the idea is that the words in the checklist are fixed, and then the boxes are marked ✅/❌.
