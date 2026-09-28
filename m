From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ci/github-script:_only_trigger_Maintainers_elig?= =?utf-8?q?ible_to_merge_message_=E2=80=A6?=
Date: Mon, 28 Sep 2026 15:23:59 +0000
Message-ID: <566539.rc4123952328@nixpkgs.nixlore.dev>
In-Reply-To: <566539.rc4123361538@nixpkgs.nixlore.dev>
References: <566539@nixpkgs.nixlore.dev> <566539.rc4123361538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566539#discussion_r4123952328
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


> The PR had already been approved by a maintainer, more maintainer attention wouldn't have helped there

I don't think the list of eligible maintainers attracts any additional attention; it doesn't ping them for example. Rather it informs the person who tried to use the bot, other maintainers, and anyone else interested: who the actual people are who _would_ be able to use the bot.\*

_\*as and when other criteria is met_

Looking at the _actual_ checklist, the only scenario where that could be useful information is:
1. A committer approves (but doesn't merge)
2. An eligible maintainer wants to merge using the bot

Other than a committer approval, the alternative criteria can't really change on an already open PR (ci backport, opened by a committer, etc), unless maybe the PR author gains commit bit some time later, I suppose. That said, other scenarios may emerge if/when the bot's scope increases to being usable in other scenarios, of course.
