From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Tue, 18 Aug 2026 03:10:00 +0000
Message-ID: <553786.rc3800707414@nixpkgs.nixlore.dev>
In-Reply-To: <553786.patch.30a8636adf7e@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.patch.30a8636adf7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3800707414
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/check-target-branch.ts b/ci/github-script/check-target-branch.ts
> @@ -40,6 +44,92 @@ type ChangedPaths = {
> [...]
> +    reviewKey,
> +  })
> +}
> +
> +async function postNixosRebuildReview(facts: TargetBranchReviewFacts) {
> +  const { github, context, core, dry, base, maxRebuildCount } = facts
> +  let branchText: string
> +  if (base === 'master' && maxRebuildCount >= 500) {

This is not ideal: render functions embed policy decisions and may drift from the actual policy. We could refactor it further so that the decision maker function returns suggested branch etc. - that would then be consumed by the renderer functions. I'm leaving it off this PR that is already a bit too wide scoped.
