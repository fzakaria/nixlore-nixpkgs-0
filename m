From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 17:55:16 +0000
Message-ID: <450864.rc2449220909@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.428bd8f1a256@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.428bd8f1a256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449220909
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

I think we should rewrite this along the lines of the following workflow:
- Open the PR with your new team, include the `github` field immediately.
- Create the GItHub team and request maintainer group parent.
- Have a -core member or org owner approve it.
- (Optionally manually trigger a sync of the workflow - let's add a manual trigger on top of the scheduled!)
- Make sure we only merge the PR once the team is synced. Would this currently fail CI?

TLDR: We should not suggest to create teams first and then add the github field later - let's make sure this all happens immediately.
