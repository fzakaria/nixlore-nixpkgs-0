From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 14:45:39 +0000
Message-ID: <480141.rc2694673767@nixpkgs.nixlore.dev>
In-Reply-To: <480141.rc2694617591@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev> <480141.rc2694617591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2694673767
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

Also be aware of:

https://github.com/NixOS/nixpkgs/blob/54671be46b6c40328559e3c06b7b31a919455b00/ci/README.md?plain=1#L17-L19

I think this step is trivial enough not to need implementing in JS, so this is more an FYI.
