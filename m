From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 19:05:47 +0000
Message-ID: <480395.rc2695609000@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2695609000
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -53,6 +55,57 @@ jobs:
> [...]
> +            ).filter((sha) => sha !== null)
> +
> +            if (commitsModifyingPinned.length === 0) {
> +              core.setFailed("Error: ci/pinned.json was not modified in this PR")
> +              return
> +            } else if (commitsModifyingPinned.length > 1) {
> +              core.setFailed(
> +                `Error: Multiple commits touch ci/pinned.json in this PR:\n${commitsModifyingPinned.join(

FYI: a PR that modifies _and_ reverts its modifications will bypass this; if `ci/pinned` is not affected by the overall PR diff, then `inputs.testVersions` is unset and this job is not run.

That's not a big deal, and is probably the correct behavior. It just tripped up my testing 😅
