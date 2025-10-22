From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 14:29:32 +0000
Message-ID: <450864.rc2452308671@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449220909@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449220909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452308671
X-GitHub-Login: infinisil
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

Perhaps it wasn't clear: If we programmatically add all the synced teams to `lib.teams` automatically, there won't be a need for manual PRs anymore, because as soon as the automated sync is merged, `lib.teams` will have it. This is consistent by design, no extra human involvement necessary.
