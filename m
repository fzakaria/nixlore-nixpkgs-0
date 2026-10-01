From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/gaming: init
Date: Thu, 01 Oct 2026 19:42:13 +0000
Message-ID: <565441.c5939186408@nixpkgs.nixlore.dev>
In-Reply-To: <565441@nixpkgs.nixlore.dev>
References: <565441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565441#issuecomment-5939186408
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR tries to add a new team, but is blocked by the weekly `github-teams.json` sync. Is the intent to wait until monday for the next autosync, or can it e.g. be run manually as a part of this PR?

Essentially, [teams.yml](https://github.com/NixOS/nixpkgs/actions/workflows/teams.yml) is responsible for a one-way-sync from GitHub to Nixpkgs, and [PR / Check / manual-file-edits](https://github.com/NixOS/nixpkgs/blob/218df4029fc491b5786e91a3dd29be99033dd62f/.github/workflows/check.yml#L97) is responsible for ensuring we don't edit `github-teams.json` manually on the Nixpkgs side. You don't necessarily have to _wait_ for `teams.yml`'s scheduled run though, if you have commit bit you can also trigger it manually via `workflow_dispatch` (_"run"_ in the web UI).

IIUC, for the sync to "see" the team, it must first have triage access to Nixpkgs. Usually, this is achieved via being an "accepted" child of `@NixOS/nixpkgs-maintainers`.

So the typical flow is:
1. Create the team (done).
1. Grant the team permissions on Nixpkgs (e.g. by becoming a child of `nixpkgs-maintainers`).
1. Run `sync.yml` workflow (manually or via schedule)
1. Merge the sync PR
1. Rebase this PR on the updated `master`
