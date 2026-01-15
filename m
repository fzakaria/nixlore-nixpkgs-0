From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 20:17:00 +0000
Message-ID: <480395.rc2695819276@nixpkgs.nixlore.dev>
In-Reply-To: <480395@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2695819276
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -90,6 +90,7 @@ jobs:
>      with:
>        artifact-prefix: ${{ inputs.artifact-prefix }}
>        mergedSha: ${{ needs.prepare.outputs.mergedSha }}
> +      headSha: ${{ needs.prepare.outputs.mergedSha }}

Alternatively, we could mark `inputs.headSha` as _not_ required in `eval.yml`. Technically, it's only required when `testVersions` is truthy, right?
