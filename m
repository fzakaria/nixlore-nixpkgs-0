From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] teams/radicle: init
Date: Mon, 30 Mar 2026 12:55:43 +0000
Message-ID: <503028.r4030361955@nixpkgs.nixlore.dev>
In-Reply-To: <503028@nixpkgs.nixlore.dev>
References: <503028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503028#pullrequestreview-4030361955
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked:
```console
$ nix eval -f lib teams.radicle.githubMaintainers --json | jq '.[].github'
"Defelo"
```
And:
```console
$ nix eval -f lib teams.radicle.members --json | jq '.[].github'
"Defelo"
"ju1m"
"lorenzleutgeb"
"matthiasbeyer"
```

AFAIU:
1. The `radicle` team will depend on… Github's database (synced in `maintainers/github-teams.json`) to be managed.
2. Adding or removing members to the `radicle` team will be gated by `githubMaintainers` (is that correct?), currently @Defelo 
3. Using Github's database to manage the `radicle` team will be mandatory,
people cannot add themselves as `members` to the `radicle` team in `maintainers/team-list.nix`:
> error: lib.teams.radicle: Both `members` and `github` is set, but the former is synced from the latter

But they can still add themselves as `maintainers` to individual packages/services/tests,
especially if adding themselves to a team feels too daunting for them.

LGTM, thanks @Defelo

Reviewed-by: ju1m <ju1m@users.noreply.github.com>
