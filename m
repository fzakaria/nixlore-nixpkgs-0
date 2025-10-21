From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 22:20:31 +0000
Message-ID: <450864.rc2449856029@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449220909@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449220909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449856029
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

Hmm, I'm not sure about this, because indeed CI will fail if the team isn't synced yet, so in practice this means the PR author will need to close/reopen or rebase the PR to trigger a new CI run once synced, which is quite involved for something so simple.

I think your goals can probably be solved better differently:
- If the goal is to have a place to explicitly request the nesting under nixpkgs-maintainers in case the native GitHub parenting request gets lost, I recommend opening an explicit issue for that, a-la https://github.com/NixOS/nixpkgs/issues/234293. Compared to committer requests, there's no additional privileges to gain here, so there shouldn't ever be longer discussions either.
- If the goal is to move towards having all Nixpkgs teams be in `lib.teams`, this can be done without any human involvement by just more or less programmatically adding all the synced teams to `lib.teams`. So once the parenting request is accepted, it will show up in `lib.teams` automatically a few days later. And if teams ever get removed while still in use via `lib.teams`, CI of the sync PR would fail.
