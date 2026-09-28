From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ci/github-script:_only_trigger_Maintainers_elig?= =?utf-8?q?ible_to_merge_message_=E2=80=A6?=
Date: Mon, 28 Sep 2026 14:30:17 +0000
Message-ID: <566539.rc4123361538@nixpkgs.nixlore.dev>
In-Reply-To: <566539.r5340149835@nixpkgs.nixlore.dev>
References: <566539@nixpkgs.nixlore.dev> <566539.r5340149835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566539#discussion_r4123361538
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -355,7 +359,12 @@ export async function handleMerge({
>        '',
>      ]
>  
> -    if (eligible.size > 0 && !eligible.has(comment.user.id)) {
> +    // Display Tip only if this is ready to merge by a maintainer
> +    if (
> +      mergeableByMaintainer &&

Just had a thought: I wonder if when `!mergeableByMaintainer` we may still want to _list out_ the relevant maintainers, but with a different wording that doesn't imply the PR is currently in a mergable (by them) state?

My thought process is that this tip was originally meant to clarify the:
> x is a maintainer of all touched packages on the master branch.

failure mode. We probably still want to answer "who are the maintainers of all touched packages" question even if the PR is not yet in a mergable state.
