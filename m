From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: move eval from push to queue
Date: Tue, 14 Oct 2025 16:06:57 +0000
Message-ID: <451926.rc2429719549@nixpkgs.nixlore.dev>
In-Reply-To: <451926.patch.7ed2c7e297db@nixpkgs.nixlore.dev>
References: <451926@nixpkgs.nixlore.dev> <451926.patch.7ed2c7e297db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451926#discussion_r2429719549
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -26,13 +41,30 @@ jobs:
>        mergedSha: ${{ inputs.mergedSha || github.event.merge_group.head_sha }}
>        targetSha: ${{ inputs.targetSha || github.event.merge_group.base_sha }}
>  
> +  eval:
> +    name: Eval
> +    needs: [prepare]
> +    uses: ./.github/workflows/eval.yml
> +    # Those are not actually used in the merge queue, but will throw an error if not set.

What do you mean by they "throw an error" if unset? Who throws what error? (I don't understand how a permission we're not using can be required.)

Also, very minor grammar nit: "those" is used _after_ the items in question, while "these" is used before.
