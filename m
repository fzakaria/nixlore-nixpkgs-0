From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 10:50:34 +0000
Message-ID: <450864.rc2451626087@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449220909@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449220909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2451626087
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -158,13 +158,17 @@ If the team lists no specific membership policy, feel free to merge changes to t
> [...]
> +As an alternative to tracking team members in `team-list.nix`, a corresponding GitHub team can be created and its members subsequently maintained by any org member.
>  When creating the team it should be created with the `nixpkgs-maintainers` team as parent.
>  Once approved, the team will have the right privileges to be pinged and requested for review in Nixpkgs.
>  
>  > [!TIP]
>  > The team name should be as short as possible; because it is nested under the maintainers group, no -maintainers suffix is needed.
>  
> +After the first [weekly team sync](../.github/workflows/team-sync.yml) with the new team, it's then also possible to link it to the entry in `team-list.nix` by setting its `github` field to the GitHub team name.

My goal is neither of these. Instead it is to merge a consistent state immediately on the first PR.

This is similar to the problems I see with maintainers - I posted a long comment on that in the issue. They are added to the repo first, then invited - this leaves a phase of inconsistency until they accept the invite. Or if they don't, it messes more things up. My goal is to eventually change the maintainer stuff, so that this is immediately consistent.

So let's try to achieve the same here: You shouldn't merge a team with an empty member list, but you also shouldn't merge a team with a temporary member list that does not reflect the already created GitHub team. By sorting everything out *before* merging the PR, we have a nice checklist in form of CI checks in the PR: CI is still failing? Yes, that's because the GitHub team was not created or synced, yet. That's clean and consistent. Once it is, we can re-run CI and can tell everything is good now.
