From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/pinned.json: update
Date: Sat, 26 Sep 2026 13:43:54 +0000
Message-ID: <566326.rc4111538815@nixpkgs.nixlore.dev>
In-Reply-To: <566326.patch.fb37e8e8bd6c@nixpkgs.nixlore.dev>
References: <566326@nixpkgs.nixlore.dev> <566326.patch.fb37e8e8bd6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566326#discussion_r4111538815
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pull-request-target.yml b/.github/workflows/pull-request-target.yml
> @@ -92,15 +92,15 @@ jobs:
> [...]
>        mergedSha: ${{ needs.prepare.outputs.mergedSha }}
>        targetSha: ${{ needs.prepare.outputs.targetSha }}
>  
>    eval:
>      name: Eval
>      needs: [prepare]
> -    uses: ./.github/workflows/eval.yml
> +    uses: $/.github/workflows/eval.yml

**Out of scope:** A great next step after using `$/` to reference actions and workflows would be using `github.workflow_sha` for checking out `ci/` support files. At that point our whole CI stack will be in sync, even when the workflow comes from a different branch to the event's branch (such as `pull_request_target`).
