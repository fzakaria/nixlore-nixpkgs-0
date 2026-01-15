From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 14:30:20 +0000
Message-ID: <480141.rc2694617591@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2694617591
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -44,15 +45,38 @@ jobs:
> [...]
>              ci/pinned.json
>  
> +      - name: Find commit that touched ci/pinned.json
> +        id: find-pinned-commit
> +        run: |
> +          cd untrusted
> +          # Find all commits between target and merged that touched ci/pinned.json
> +          COMMITS=$(git log --format=%H ${{ inputs.targetSha }}..${{ inputs.mergedSha }} -- ci/pinned.json)

> I know there are some lint issues with this commit

I haven't linted locally with treefmt, but this line jumps out. We should almost always prefer passing data into a step via its `env` and consume that data as a shell variable. That way we don't run into shell escape footguns by directly interpolating raw strings into the shell script.

In this specific case, dealing with SHA hashes, shell syntax is unlikely (impossible?), but it's still good to be consistent.

---

EDIT: [looks like](https://github.com/NixOS/nixpkgs/actions/runs/21034847045/job/60479978257?pr=480141#step:5:509) this _is_ what treefmt is complaining about:

```
 error[template-injection]: code injection via template expansion
  --> .github/workflows/eval.yml:63:45
   |
60 |         run: |
   |         --- this run block
...
63 |           COMMITS=$(git log --format=%H ${{ inputs.targetSha }}..${{ inputs.mergedSha }} -- ci/pinned.json)
   |                                             ^^^^^^^^^^^^^^^^ may expand into attacker-controllable code
   |
   = note: audit confidence → High
   = note: this finding has an auto-fix
   = help: audit documentation → https://docs.zizmor.sh/audits/#template-injection

error[template-injection]: code injection via template expansion
  --> .github/workflows/eval.yml:63:70
   |
60 |         run: |
   |         --- this run block
...
63 |           COMMITS=$(git log --format=%H ${{ inputs.targetSha }}..${{ inputs.mergedSha }} -- ci/pinned.json)
   |                                                                      ^^^^^^^^^^^^^^^^ may expand into attacker-controllable code
   |
   = note: audit confidence → High
   = note: this finding has an auto-fix
   = help: audit documentation → https://docs.zizmor.sh/audits/#template-injection
```
