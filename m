From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 14:40:59 +0000
Message-ID: <450864.rc2452344894@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449231496@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449231496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452344894
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team.yml b/.github/workflows/team.yml
> @@ -0,0 +1,77 @@
> [...]
> +      - name: Create Pull Request
> +        uses: peter-evans/create-pull-request@271a8d0340265f705b14b6d32b9829c1cb33d45e # v7.0.8
> +        with:
> +          token: ${{ steps.sync-token.outputs.token }}
> +          add-paths: maintainers/github-teams.json
> +          author: ${{ steps.user.outputs.git-string }}
> +          committer: ${{ steps.user.outputs.git-string }}
> +          commit-message: "maintainers/github-teams.json: Automated sync"

> But this is _automation_

I'd agree if it was automation to check such a convention, but this is automation for something completely different.

> We are encoding the style for this as code - this is exactly what the style-based reviews thing suggests as the best solution.

Not sure where you're reading that. The established policy doesn't mention it, and https://github.com/NixOS/nixpkgs/issues/387072 just mentions "Encoding lints in CI", which this is not. Establishing a policy or CI enforcing one is not the same as an arbitrary subset (however large) of automation adhering to an unwritten policy.

> At some point we must be allowed to discuss these things.

You're free to discuss it in the issue made for this: https://github.com/NixOS/nixpkgs/issues/281573.

> Edit: But to be crystal-clear - none of these suggestions are blocking, as I have indicated by making one of them blocking explicitly.

That's not relevant. The policy I mentioned is clear about that:

> Any style choices not covered here but that can be expressed as general rules should be left at the discretion of the authors of changes and **_not_ commented in reviews**.
