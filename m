From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Sun, 18 Jan 2026 22:13:45 +0000
Message-ID: <480395.rc2702766651@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2702766651
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -280,8 +352,12 @@ jobs:
> [...]
>              const systems = JSON.parse(process.env.SYSTEMS)
>              const versions = JSON.parse(process.env.VERSIONS)
> +            const ciPinBumpCommit = process.env.CI_PIN_BUMP_COMMIT
>  
>              core.summary.addHeading('Lix/Nix version comparison')
> +            if (ciPinBumpCommit) {
> +              core.summary.addRaw(`\n*Evaluated at commit: \`${ciPinBumpCommit}\` (commit that modified ci/pinned.json)*\n`, true)
> +            }

Q: Do we actually need to guard this behind `if (ciPinBumpCommit)`? Doesn't the report job only run when comparing versions, which only happens when ci/pinned was bumped?
