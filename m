From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 14:44:05 +0000
Message-ID: <480141.rc2694668449@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2694668449
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -280,8 +307,12 @@ jobs:
> [...]
>              const systems = JSON.parse(process.env.SYSTEMS)
>              const versions = JSON.parse(process.env.VERSIONS)
> +            const pinnedCommit = process.env.PINNED_COMMIT
>  
>              core.summary.addHeading('Lix/Nix version comparison')
> +            if (pinnedCommit) {
> +              core.summary.addRaw(`\n*Evaluated at commit: \`${pinnedCommit}\` (commit that modified ci/pinned.json)*\n`, true)
> +            }

Ideally we'd also indicate that the job ran against a specific commit in the job's `name`:
https://github.com/NixOS/nixpkgs/blob/9dd3042d57fe55ba0e0d4b16a42e99469e46937f/.github/workflows/eval.yml#L102

We probably don't want to embed the full SHA hash in the name, but maybe we should have a `versions.outputs.pinnedCommitShort` or something, representing the first 6-digits or so?
