From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Fri, 22 Aug 2025 21:55:08 +0000
Message-ID: <435929.rc2294819419@nixpkgs.nixlore.dev>
In-Reply-To: <435929.patch.956d0a744d2f@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.patch.956d0a744d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2294819419
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -119,26 +120,33 @@ jobs:
> [...]
>        mergedSha: ${{ needs.prepare.outputs.mergedSha }}
>  
> -  # This job's only purpose is to serve as a target for the "Required Status Checks" branch ruleset.
> +  # This job's only purpose is to create the target for the "Required Status Checks" branch ruleset.
>    # It "needs" all the jobs that should block merging a PR.
> -  # If they pass, it is skipped — which counts as "success" for purposes of the branch ruleset.
> -  # However, if any of them fail, this job will also fail — thus blocking the branch ruleset.
>    no-pr-failures:

How should this job appear in the status checks list?

Since it is a wrapper job that triggers a status check manually and is itself skipped when that check isn't successful, it will always show in the checks list.

When unsuccessful, this wrapper job will show as skipped. Otherwise, it'll show as successful _alongside_ the manually triggered `no PR failures` status check.

https://github.com/user-attachments/assets/a83fdfa8-3fa9-434d-9935-121066ecf353

This makes me think it should have its own, clearly distinct and uninteresting, name.

Maybe something like "Mark", "Post", or "Set" - "status", "success", "state", "required checks"? Or even something more abstract like "Unblock merge", "Sign-off CI", or "Required checks"

TL;DR: We should avoid having `no-pr-failures` appearing alongside `no PR failures` in the checks list.
