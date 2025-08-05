From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 17:27:55 +0000
Message-ID: <431146.rc2254926650@nixpkgs.nixlore.dev>
In-Reply-To: <431146.rc2254339258@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.rc2254339258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254926650
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -142,6 +142,7 @@ jobs:
>      # WARNING:
>      # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
>      # This would prevent all PRs from merging.
> +    # Needs to be the same as in merge_group.yml.

I guess we could explore ways to make things like eval only required for `merge_group`, while still having faster things like linting and cherry-pick validation required in `pr.yml`.

I'm still not convinced either way, but the example of conflict-prone PRs is valid.

IMO fine-tuning which checks run and/or are required by each workflow is something that should be done after we have the initial Merge Queue setup.

---

Wild idea: would it be reasonable to configure (some) of the required checks using labels? E.g. you could have a "conflict prone" label that tells `pr.yml` to skip some of its slower checks, or at least not require them in `no PR failures`.

That way it's an explicit opt-in to skip certain checks until the `merge_group` run, while other PRs could still use an "auto merge" that only enters the queue once CI looks green.
