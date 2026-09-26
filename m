From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ci/github-script:_only_trigger_Maintainers_elig?= =?utf-8?q?ible_to_merge_message_=E2=80=A6?=
Date: Sat, 26 Sep 2026 16:54:33 +0000
Message-ID: <566539.rc4112058825@nixpkgs.nixlore.dev>
In-Reply-To: <566539.rc4106575626@nixpkgs.nixlore.dev>
References: <566539@nixpkgs.nixlore.dev> <566539.rc4106575626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566539#discussion_r4112058825
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -355,7 +355,16 @@ export async function handleMerge({
>        '',
>      ]
>  
> -    if (eligible.size > 0 && !eligible.has(comment.user.id)) {
> +    // Display Tip only if this is ready to merge by a maintainer
> +    if (
> +      (committers.intersection(approvals).size > 0 ||
> +        (pull_request.user.login === 'nixpkgs-ci[bot]' &&

No, only maintainers can merge backports with the merge bot.
