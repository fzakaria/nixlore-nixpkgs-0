From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: add trusted maintainers
Date: Sun, 02 Nov 2025 19:41:02 +0000
Message-ID: <457770.rc2484972363@nixpkgs.nixlore.dev>
In-Reply-To: <457770.patch.ebd21f3fb4c5@nixpkgs.nixlore.dev>
References: <457770@nixpkgs.nixlore.dev> <457770.patch.ebd21f3fb4c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457770#discussion_r2484972363
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -143,6 +151,7 @@ async function handleMerge({
>      return members[team_slug]
>    }
>    const committers = await getTeamMembers('nixpkgs-committers')
> +  const trusted_maintainers = await getTeamMembers('nixpkgs-trusted-maintainers')

> - [ ] Creating the `nixpkgs-trusted-maintainers` team.

This team (obviously) needs to exist before this PR is merged. I assume @NixOS/nixpkgs-core need to sign-off on the concept as a whole.

We also need to figure out who is responsible for adding (and removing) people from the trusted-maintainers team; I assume the commit-bit-delegation have enough on their plate dealing with the committers team, so we'd want a separate process for this. How would a maintainer be nominated as "trusted"? Who would decide on the nomination?

Could this be a semi-automatic process, where any maintainer who meets some baseline (time or activity) metric is automatically nominated as trustworthy? Similar to how discourse automatically increases a user's trust level with time/activity.
